import 'package:flutter/material.dart';
import 'package:spotify/helpers/is_dark_mode.dart';

// ignore: must_be_immutable
class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppbar({
    super.key,
    this.title,
    this.back = false,
    this.action,
    this.backgroundColor,
  });
  Widget? title;
  Widget? action;
  Color? backgroundColor;
  bool back;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      actions: [action ?? Container()],
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: back == false
            ? SizedBox()
            : IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: context.isDarkMode
                        ? Colors.white.withOpacity(0.03)
                        : Colors.black.withOpacity(0.03),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 17,
                    color: context.isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
              ),
      ),
      title: title ?? Text(''),
      centerTitle: true,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
