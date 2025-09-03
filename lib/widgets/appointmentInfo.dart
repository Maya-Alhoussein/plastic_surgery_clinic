import 'package:flutter/material.dart';
import 'package:graduation_project/app_themes/themes_view.dart';


class AppointmentInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const AppointmentInfoRow({
    Key? key,
    required this.icon,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50.0),
      child: Row(
        children: [
          Icon(icon, color: Themes.lightButtonColor),
          const SizedBox(width: 15),
          Text(
            text,
            style: TextStyle(color: Themes.lightButtonColor, fontSize: 17),
          ),
        ],
      ),
    );
  }
}
