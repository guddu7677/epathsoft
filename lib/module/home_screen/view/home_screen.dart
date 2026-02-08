import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:epathosoft/core/widgets/drawer_widget.dart';
import 'package:epathosoft/module/home_screen/view/cart_screen.dart';
import 'package:epathosoft/module/home_screen/widgets/book_card.dart';
import 'package:epathosoft/module/home_screen/widgets/indivisul_test_card.dart';
import 'package:epathosoft/module/home_screen/widgets/loooking_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
drawer: const DrawerWidget(),
      backgroundColor: AppColors.bgcolor,

      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: AppColors.bgcolor,
        title: Row(
          children: const [
            Icon(Icons.location_on, color: Colors.grey, size: 18),
            SizedBox(width: 4),
            Text(
              "Location",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          const Icon(Icons.notifications_outlined, color: AppColors.iconClr),
          const SizedBox(width: 16),
IconButton(
  icon:  Icon(Icons.shopping_cart_outlined,color: AppColors.iconClr),
  onPressed: () {
    Navigator.push(
      context,
       MaterialPageRoute(builder: (_) => const CartScreen()),
    );
  },
),          const SizedBox(width: 16),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your Preferred Diagnostics Partner",
                style: AppTextstyle.black20bold,
              ),

              const SizedBox(height: 14),

              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search Test & Health Package",
                  hintStyle: AppTextstyle.Grey16w500,
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF1A73E8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: const BorderSide(color: Color(0xFFD6E4F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: const BorderSide(color: Color(0xFF1A73E8)),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Text("What Are You Looking For", style: AppTextstyle.black18bold),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: LookingCard(
                      icon: Icons.medical_services,
                      text: "Book Home Sample Collection",
                      color: Color(0xFF42A5F5),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: LookingCard(
                      icon: Icons.upload_file,
                      text: "Upload a Prescription",
                      color: Color(0xFF7E57C2),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: const [
                  Expanded(
                    child: LookingCard(
                      icon: Icons.description,
                      text: "Download Report",
                      color: Color(0xFF66BB6A),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: LookingCard(
                      icon: Icons.biotech,
                      text: "Find Our Lab",
                      color: Color(0xFFEF5350),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const SizedBox(height: 6),
              Text("Popular Health Packages", style: AppTextstyle.black18bold),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text("Choose By:  ", style: AppTextstyle.black700f16),
                  Text("Conditions  ", style: AppTextstyle.grey14),
                  Text("Lifestyle  ", style: AppTextstyle.grey14),
                  Text("Specialized", style: AppTextstyle.grey14),
                ],
              ),
              SizedBox(height: 12),
              SizedBox(
                height: 200,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: const [
                      BookCard(
                        priceOfftext: "20% OFF",
                        maintext: "Complete Blood Count",
                        pricetext: "₹1000",
                        discountext: "₹1200",
                      ),
                      SizedBox(width: 12),
                      BookCard(
                        priceOfftext: "15% OFF",
                        maintext: "Thyroid Profile",
                        pricetext: "₹800",
                        discountext: "₹950",
                      ),
                      SizedBox(width: 12),
                      BookCard(
                        priceOfftext: "15% OFF",
                        maintext: "Thyroid Profile",
                        pricetext: "₹800",
                        discountext: "₹950",
                      ),
                      SizedBox(width: 12),
                      BookCard(
                        priceOfftext: "15% OFF",
                        maintext: "Thyroid Profile",
                        pricetext: "₹800",
                        discountext: "₹950",
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColors.cardColor.withOpacity(0.3),
                ),
                child: Center(
                  child: Text(
                    "View All Packages",
                    style: AppTextstyle.black20bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text("Indivisul Test", style: AppTextstyle.black18bold),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text("Choose By:  ", style: AppTextstyle.black700f16),
                  Text("Conditions  ", style: AppTextstyle.grey14),
                  Text("Lifestyle Disorders  ", style: AppTextstyle.grey14),
                  Text("Specialized", style: AppTextstyle.grey14),
                ],
              ),
              SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [IndivisulTestCard(
                    maintext: "114g fish IGH gain fdsh fj",
                    pricetext: "5500",
                  ),
                  SizedBox(width: 12,),
                   IndivisulTestCard(
                maintext: "114g fish IGH gain fdsh fj",
                pricetext: "5500",
              ),
                                SizedBox(width: 12,),
                   IndivisulTestCard(
                maintext: "114g fish IGH gain fdsh fj",
                pricetext: "5500",
              ),
                                SizedBox(width: 12,),
                   IndivisulTestCard(
                maintext: "114g fish IGH gain fdsh fj",
                pricetext: "5500",
              ),
               ] ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
