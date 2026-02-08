import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final String priceOfftext;
  final String maintext;
  final String pricetext;
  final String discountext;

  const BookCard({
    super.key,
    required this.priceOfftext,
    required this.maintext,
    required this.pricetext,
    required this.discountext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(priceOfftext, style: AppTextstyle.white12),
              ),
              const Icon(Icons.info_outline, size: 22, color: Colors.grey),
            ],
          ),

          const SizedBox(height: 12),

          Text(maintext, style: AppTextstyle.black700f16, maxLines: 2),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(pricetext, style: AppTextstyle.black700f16),
              const SizedBox(width: 6),
              Text(
                discountext,
                style: AppTextstyle.Grey16w500.copyWith(
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),

          Center(
            child: Container(
              height: 32,
              width: 90,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppColors.buttonClr),
              ),
              child: Text("Book", style: AppTextstyle.boldblack14),
            ),
          ),
        ],
      ),
    );
  }
}
