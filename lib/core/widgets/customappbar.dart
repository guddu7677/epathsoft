import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:flutter/material.dart';
class Customappbar extends StatelessWidget
    implements PreferredSizeWidget {

  final String title;
  final VoidCallback? onTap;

  const Customappbar({
    super.key,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.bgcolor,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: onTap ?? () => Navigator.pop(context),
      ),
      title: Text(title, style: AppTextstyle.blacksemif18),
      centerTitle: true,
      // bottom: PreferredSize(
      //   preferredSize: const Size.fromHeight(1),
      //   child: Container(height: 1, color: Colors.white),
      // ),
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + 1);
}
