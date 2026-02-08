import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:flutter/material.dart';

class HighlightedItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const HighlightedItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.buttonClr.withOpacity(0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.buttonClr),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.buttonClr),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
