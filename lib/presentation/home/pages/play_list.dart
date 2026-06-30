import 'package:flutter/material.dart';
import 'package:spotify/common/widget/custom_appbar.dart';
import 'package:spotify/presentation/home/widgets/play_list.dart';

class PlayListPage extends StatelessWidget {
  const PlayListPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        back: true,
        title: Text(
          'Play List',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(child: PlayList(isLimited: false)),
      ),
    );
  }
}
