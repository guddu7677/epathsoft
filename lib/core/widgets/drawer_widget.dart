import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/widgets/drawer_item_widget.dart';
import 'package:epathosoft/core/widgets/orderandreport_widget.dart';
import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.bgcolor,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blueGrey,
                    child: Icon(Icons.person, size: 32, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "hhv",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "ID: EPS020630",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.edit, size: 20),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  Expanded(
                    child: HighlightedItem(
                      icon: Icons.description,
                      title: "My Reports",
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: HighlightedItem(
                      icon: Icons.inventory_2,
                      title: "My Orders",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.9,
                children:  [
                  DrawerItem(icon: Icons.edit_document, title: "Book Home\nCollection"),
                  DrawerItem(icon: Icons.science, title: "Book\nRadiology"),
                  DrawerItem(icon: Icons.upload_file, title: "Upload\nPrescription"),
                  DrawerItem(icon: Icons.call, title: "Request\nCall Back"),
                  DrawerItem(icon: Icons.favorite, title: "Care Health\nPackage"),
                  DrawerItem(icon: Icons.location_on, title: "Find a\nCenter"),
                  DrawerItem(icon: Icons.group, title: "My Family"),
                  DrawerItem(icon: Icons.person, title: "My Profile"),
                  DrawerItem(icon: Icons.monitor_heart, title: "Health\nTracker"),
                  DrawerItem(icon: Icons.support_agent, title: "Contact Us"),
                  DrawerItem(icon: Icons.lock, title: "Change\nPassword"),
                  DrawerItem(icon: Icons.star_rate, title: "Rate Us"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
