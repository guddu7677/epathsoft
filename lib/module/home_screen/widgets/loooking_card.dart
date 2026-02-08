import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

class LookingCard extends StatelessWidget {
  final String text;
  final Color color;
  final IconData icon;

  const LookingCard({
    super.key,
    required this.text,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 36),
          SizedBox(width: 4,),
          Expanded(
            child: Text(
              text,
              style: AppTextstyle.semi18white,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
