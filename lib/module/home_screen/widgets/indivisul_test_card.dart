import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

class IndivisulTestCard extends StatelessWidget {
  final String maintext;
  final String pricetext;

  const IndivisulTestCard({
    super.key,
    required this.maintext,
    required this.pricetext,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: AppColors.cardColor.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.science_outlined                    ,
                    size: 18,
                    color: Colors.black,
                  ),
                ),
              ),
              const Icon(
                Icons.info_outline,
                size: 22,
                color: Colors.grey,
              ),
            ],
          ),

          Text(
            maintext,
            style: AppTextstyle.black700f16,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "₹ $pricetext",
                style: AppTextstyle.black700f16,
              ),
              InkWell(
                onTap: () {
                },
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  height: 32,
                  width: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.buttonClr),
                  ),
                  child: Text(
                    "Book",
                    style: AppTextstyle.boldblack14,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
