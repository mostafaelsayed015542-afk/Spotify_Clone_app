import 'dart:convert';
import 'dart:io';
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;

/// Data model representing a music track.
class Track {
  final String id;
  final String name;
  final String path;
  final String title;
  final String artist;

  Track({
    required this.id,
    required this.name,
    required this.path,
    required this.title,
    required this.artist,
  });

  /// Converts the track to a JSON Map for local storage.
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'path': path,
        'title': title,
        'artist': artist,
      };

  /// Creates a track from local JSON.
  factory Track.fromJson(Map<String, dynamic> json) {
    return Track(
      id: json['id'] as String,
      name: json['name'] as String,
      path: json['path'] as String,
      title: json['title'] as String,
      artist: json['artist'] as String,
    );
  }

  /// Parses a track from a Firestore REST API Document payload.
  factory Track.fromFirestoreJson(Map<String, dynamic> doc) {
    final docName = doc['name'] as String? ?? '';
    final nameParts = docName.split('/');
    final docId = nameParts.isNotEmpty ? nameParts.last : '';
    final fields = doc['fields'] as Map<String, dynamic>? ?? {};

    return Track(
      id: docId,
      name: fields['name']?['stringValue'] as String? ?? '',
      path: fields['path']?['stringValue'] as String? ?? '',
      title: fields['title']?['stringValue'] as String? ?? '',
      artist: fields['artist']?['stringValue'] as String? ?? '',
    );
  }

  /// Converts a track to the structured Firestore REST API Document format.
  Map<String, dynamic> toFirestoreFields() => {
        'fields': {
          'id': {'stringValue': id},
          'name': {'stringValue': name},
          'path': {'stringValue': path},
          'title': {'stringValue': title},
          'artist': {'stringValue': artist},
        }
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Track &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          path == other.path &&
          title == other.title &&
          artist == other.artist;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      path.hashCode ^
      title.hashCode ^
      artist.hashCode;

  @override
  String toString() => 'Track(id: $id, title: $title, artist: $artist)';
}

/// Scans a directory for audio assets matching supported extensions.
class MusicScanner {
  final Directory directory;
  final List<String> supportedExtensions;

  MusicScanner(String path, {List<String>? extensions})
      : directory = Directory(path),
        supportedExtensions = extensions ??
            ['.mp3', '.wav', '.m4a', '.flac', '.ogg', '.aac'];

  /// Scans the directory and returns a list of audio files.
  List<File> scan() {
    print('[Scanner] Scanning directory: "${directory.path}"...');

    if (!directory.existsSync()) {
      print('[Scanner] Error: Directory "${directory.path}" does not exist.');
      return [];
    }

    try {
      final files = directory
          .listSync(recursive: false, followLinks: false)
          .whereType<File>()
          .where((file) {
            final ext = _getFileExtension(file.path);
            return supportedExtensions.contains(ext.toLowerCase());
          })
          .toList();

      print('[Scanner] Found ${files.length} audio file(s).');
      return files;
    } catch (e) {
      print('[Scanner] Exception occurred while scanning directory: $e');
      return [];
    }
  }

  String _getFileExtension(String path) {
    final dotIndex = path.lastIndexOf('.');
    if (dotIndex == -1) return '';
    return path.substring(dotIndex);
  }
}

/// Extracts clean metadata from audio files based on standard naming conventions.
class MetadataExtractor {
  static const Map<String, String> _knownArtists = {
    'amrw_dyab': 'Amr Diab',
    'tamr_aashwr': 'Tamer Ashour',
  };

  /// Extracts metadata and creates a [Track] object.
  static Track extract(File file, int index) {
    final filename = file.uri.pathSegments.last;

    // 1. Remove extension
    final dotIndex = filename.lastIndexOf('.');
    var cleanName =
        dotIndex != -1 ? filename.substring(0, dotIndex) : filename;

    // 2. Remove common web prefix (Albumaty.Com, Sm3ha.Com, Melody4Arab.Com, etc.)
    final prefixRegex = RegExp(
      r'^(albumaty|sm3ha|melody4arab|salmin_music)\.com_*',
      caseSensitive: false,
    );
    cleanName = cleanName.replaceFirst(prefixRegex, '');

    // Normalize multiple underscores or spaces into single underscores
    cleanName = cleanName.replaceAll(RegExp(r'_+'), '_');
    cleanName = _trimUnderscoresAndSpaces(cleanName);

    // 3. Determine Artist & Title
    String artist = 'Unknown Artist';
    String title = cleanName;
    bool matched = false;

    // Check if starts with a known artist prefix
    for (final entry in _knownArtists.entries) {
      if (cleanName.toLowerCase().startsWith(entry.key) ||
          cleanName.toLowerCase().startsWith('${entry.key}_')) {
        artist = entry.value;
        var rawTitle = cleanName.substring(entry.key.length);
        rawTitle = _trimUnderscoresAndSpaces(rawTitle);
        title = _capitalizeWords(rawTitle);
        matched = true;
        break;
      }
    }

    // Fallback heuristic for other filenames
    if (!matched) {
      final parts = cleanName.split('_').where((s) => s.isNotEmpty).toList();
      if (parts.length >= 2) {
        if (parts.length == 2) {
          artist = _capitalizeWords(parts[0]);
          title = _capitalizeWords(parts[1]);
        } else {
          // Assume the first two words are the artist, and the rest is the title
          artist = _capitalizeWords('${parts[0]} ${parts[1]}');
          title = _capitalizeWords(parts.sublist(2).join(' '));
        }
      } else {
        title = _capitalizeWords(cleanName);
      }
    }

    // 4. Generate a clean, deterministic, URL-safe ID for Firestore
    final cleanId = cleanName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9_]'), '_')
        .replaceAll(RegExp(r'_+'), '_');
    final id = cleanId.isNotEmpty ? cleanId : 'track_${index}';

    // 5. Build relative path to assets folder (relative to assets/)
    final relativePath = 'music/$filename';

    return Track(
      id: id,
      name: filename,
      path: relativePath,
      title: title,
      artist: artist,
    );
  }

  static String _trimUnderscoresAndSpaces(String s) {
    var result = s;
    while (result.startsWith('_') || result.startsWith(' ')) {
      result = result.substring(1);
    }
    while (result.endsWith('_') || result.endsWith(' ')) {
      result = result.substring(0, result.length - 1);
    }
    return result;
  }

  static String _capitalizeWords(String s) {
    if (s.isEmpty) return s;
    final raw = s.replaceAll('_', ' ').replaceAll(RegExp(r'\s+'), ' ');
    return raw.split(' ').map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }
}

/// Synchronizes track metadata to Firebase Firestore.
class FirestoreSynchronizer {
  final String projectId;
  final String collectionId = 'music_assets';
  final http.Client client;

  FirestoreSynchronizer({
    required this.projectId,
    required this.client,
  });

  String get _baseUri =>
      'https://firestore.googleapis.com/v1/projects/$projectId/databases/(default)/documents';

  /// Fetches all current tracks in the Firestore collection.
  Future<List<Track>> fetchRemoteTracks() async {
    final url = Uri.parse('$_baseUri/$collectionId?pageSize=200');
    final response = await client.get(url);

    if (response.statusCode == 404) {
      // Collection does not exist yet
      return [];
    }

    if (response.statusCode != 200) {
      throw HttpException(
          'Failed to retrieve remote Firestore documents: ${response.statusCode} - ${response.body}');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic>? documents = data['documents'];
    if (documents == null) return [];

    return documents
        .map((doc) => Track.fromFirestoreJson(doc as Map<String, dynamic>))
        .toList();
  }

  /// Performs differential sync between local and remote tracks.
  Future<void> sync(List<Track> localTracks) async {
    print('\n[Sync] Initializing differential synchronization with Firestore...');
    try {
      final remoteTracks = await fetchRemoteTracks();

      final Map<String, Track> remoteMap = {
        for (var track in remoteTracks) track.id: track
      };
      final Map<String, Track> localMap = {
        for (var track in localTracks) track.id: track
      };

      final List<Track> toUpload = [];
      final List<String> toDelete = [];

      // Detect updates or creations
      for (final local in localTracks) {
        final remote = remoteMap[local.id];
        if (remote == null) {
          toUpload.add(local);
        } else if (remote != local) {
          print('[Sync] Meta mismatch detected for ID "${local.id}". Will update.');
          toUpload.add(local);
        }
      }

      // Detect deletions
      for (final remote in remoteTracks) {
        if (!localMap.containsKey(remote.id)) {
          toDelete.add(remote.id);
        }
      }

      print('[Sync] Analysis complete:');
      print('  • Total Local Tracks: ${localTracks.length}');
      print('  • Total Remote Tracks: ${remoteTracks.length}');
      print('  • Tracks to Upload (New/Updated): ${toUpload.length}');
      print('  • Tracks to Delete: ${toDelete.length}');

      if (toUpload.isEmpty && toDelete.isEmpty) {
        print('[Sync] Status: Up-to-date. No Firestore modifications required.');
        return;
      }

      // Process Upserts
      for (final track in toUpload) {
        final url = Uri.parse('$_baseUri/$collectionId/${track.id}');
        final response = await client.patch(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(track.toFirestoreFields()),
        );

        if (response.statusCode == 200) {
          print('[Sync] Successfully upserted track: "${track.title}" (ID: ${track.id})');
        } else {
          print(
              '[Sync] Error upserting track "${track.id}": ${response.statusCode} - ${response.body}');
        }
      }

      // Process Deletions
      for (final id in toDelete) {
        final url = Uri.parse('$_baseUri/$collectionId/$id');
        final response = await client.delete(url);

        if (response.statusCode == 200) {
          print('[Sync] Successfully deleted Firestore document: (ID: $id)');
        } else {
          print(
              '[Sync] Error deleting document "$id": ${response.statusCode} - ${response.body}');
        }
      }

      print('[Sync] Firestore synchronization finished.');
    } catch (e) {
      print('[Sync] Critical Error during synchronization: $e');
    }
  }
}

void main() async {
  print('==================================================');
  print('          Music Assets Sync Workflow              ');
  print('==================================================\n');

  final musicDirPath = 'assets/music';
  final outputJsonPath = '$musicDirPath/filedata.json';

  // 1. Scan the music directory
  final scanner = MusicScanner(musicDirPath);
  final audioFiles = scanner.scan();

  if (audioFiles.isEmpty) {
    print('[Main] Warning: No music assets found in "$musicDirPath".');
  }

  // 2. Extract metadata
  final List<Track> tracks = [];
  final Set<String> detectedIds = {};

  for (var i = 0; i < audioFiles.length; i++) {
    final track = MetadataExtractor.extract(audioFiles[i], i);
    
    // Check for ID duplicates (edge case protection)
    if (detectedIds.contains(track.id)) {
      print('[Main] Warning: Duplicate track ID "${track.id}" detected for file "${track.name}". Skipping to avoid collision.');
      continue;
    }
    
    detectedIds.add(track.id);
    tracks.add(track);
  }

  // 3. Serialize and write filedata.json
  print('[Main] Generating output file: "$outputJsonPath"...');
  try {
    final jsonEncoder = JsonEncoder.withIndent('  ');
    final jsonString = jsonEncoder.convert(tracks.map((t) => t.toJson()).toList());
    
    final outputFile = File(outputJsonPath);
    outputFile.writeAsStringSync(jsonString);
    print('[Main] Generated successfully! Saved ${tracks.length} tracks.');
  } catch (e) {
    print('[Main] Error writing JSON file: $e');
    exit(1);
  }

  // 4. Firestore Sync (Credentials check)
  http.Client? authClient;
  String? projectId;

  // Try service account first
  final credentialFile = File('firebase-credentials.json');
  if (credentialFile.existsSync()) {
    print('\n[Main] Service Account credentials detected. Preparing sync...');
    try {
      final credentialsJson = credentialFile.readAsStringSync();
      final credentialsMap = jsonDecode(credentialsJson) as Map<String, dynamic>;
      projectId = credentialsMap['project_id'] as String?;

      if (projectId == null || projectId.isEmpty) {
        print('[Main] Error: "project_id" not found in firebase-credentials.json.');
        exit(1);
      }

      final credentials = ServiceAccountCredentials.fromJson(credentialsJson);
      final scopes = ['https://www.googleapis.com/auth/datastore'];
      authClient = await clientViaServiceAccount(credentials, scopes);
    } catch (e) {
      print('[Main] Failed to authenticate with Service Account credentials: $e');
    }
  }

  // Try Firebase CLI login credentials next if no client is created yet
  if (authClient == null) {
    final cliCredsFile = _findFirebaseCliCredentials();
    if (cliCredsFile != null) {
      print('\n[Main] Firebase CLI credentials detected. Preparing sync...');
      try {
        final content = cliCredsFile.readAsStringSync();
        final data = jsonDecode(content) as Map<String, dynamic>;
        
        final tokens = data['tokens'] as Map<String, dynamic>?;
        final refreshToken = tokens?['refresh_token'] as String?;
        final currentAccessToken = tokens?['access_token'] as String?;

        if (refreshToken != null) {
          projectId = _findProjectId() ?? 'spotify-app-3f868';
          print('[Main] Authenticated user email: ${data['user']?['email'] ?? 'unknown'}');
          print('[Main] Target Project ID: $projectId');
          
          print('[Main] Refreshing access token...');
          final refreshedToken = await _refreshUserToken(refreshToken);
          final accessToken = refreshedToken ?? currentAccessToken;

          if (accessToken != null) {
            authClient = _AuthenticatedClient(accessToken);
          } else {
            print('[Main] Warning: Could not refresh access token.');
          }
        }
      } catch (e) {
        print('[Main] Failed to load Firebase CLI credentials: $e');
      }
    }
  }

  // Run sync if we successfully authenticated
  if (authClient != null && projectId != null) {
    try {
      final synchronizer = FirestoreSynchronizer(
        projectId: projectId,
        client: authClient,
      );

      await synchronizer.sync(tracks);
    } finally {
      authClient.close();
    }
  } else {
    print('\n==================================================');
    print('                Offline Mode Active               ');
    print('==================================================');
    print('Local scanning and filedata.json generation is complete.');
    print('To enable automatic synchronization to Firebase Firestore:');
    print('1. Go to Firebase Console > Project Settings > Service Accounts.');
    print('2. Click "Generate new private key" to download the JSON credentials.');
    print('3. Save it as "firebase-credentials.json" in this project\'s root folder.');
    print('   OR log in using the Firebase CLI (`firebase login`).');
    print('4. Re-run this script.');
    print('==================================================');
  }
}

File? _findFirebaseCliCredentials() {
  final home = Platform.environment['USERPROFILE'] ?? Platform.environment['HOME'];
  if (home == null) return null;
  
  final file = File('$home/.config/configstore/firebase-tools.json');
  if (file.existsSync()) {
    return file;
  }
  return null;
}

String? _findProjectId() {
  final firebaseJsonFile = File('firebase.json');
  if (firebaseJsonFile.existsSync()) {
    try {
      final content = firebaseJsonFile.readAsStringSync();
      final match = RegExp(r'"projectId"\s*:\s*"([^"]+)"').firstMatch(content);
      if (match != null) {
        return match.group(1);
      }
    } catch (_) {}
  }
  return null;
}

Future<String?> _refreshUserToken(String refreshToken) async {
  try {
    final response = await http.post(
      Uri.parse('https://oauth2.googleapis.com/token'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'client_id': '563584335869-fgrhgmd47bqnekij5i8b5pr03ho849e6.apps.googleusercontent.com',
        'grant_type': 'refresh_token',
        'refresh_token': refreshToken,
      },
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['access_token'] as String?;
    }
  } catch (e) {
    print('[Auth] Failed to refresh Firebase CLI access token: $e');
  }
  return null;
}

class _AuthenticatedClient extends http.BaseClient {
  final String _accessToken;
  final http.Client _inner = http.Client();

  _AuthenticatedClient(this._accessToken);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = 'Bearer $_accessToken';
    return _inner.send(request);
  }

  @override
  void close() {
    _inner.close();
    super.close();
  }
}
