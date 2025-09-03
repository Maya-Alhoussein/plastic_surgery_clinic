import 'package:flutter/material.dart';
import 'package:graduation_project/app_themes/themes_view.dart';

class NotificationIconShape extends StatelessWidget {
  final IconData iconData;
  final Color iconColor;
  final double iconSize;
  final String text;
  final Color textColor;

  const NotificationIconShape({
    Key? key,
    required this.iconData,
    required this.iconColor,
    required this.iconSize,
    required this.text,
    required this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Stack(
        children: [
          Icon(
            iconData,
            size: iconSize,
            color: iconColor,
          ),
          if (text != "0")
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: Container(
                padding: const EdgeInsets.all(4.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Themes.lightThemeColor),
                  shape: BoxShape.circle,
                  color: Themes.white,
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 10.0,
                    color: textColor, // Assuming white based on image
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
