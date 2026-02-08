import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  final List<Map<String, String>> cartItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,

      appBar: AppBar(
        backgroundColor: AppColors.bgcolor,
        elevation: 0,
        leading:  BackButton(color: Colors.black),
        title: Text(
          "Cart",
          style: AppTextstyle.black700f18,
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: cartItems.isEmpty
                ? _emptyCart()
                : _cartList(),
          ),

          _totalSection(),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: cartItems.isEmpty ? null : () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonClr,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  "Proceed",
                  style: AppTextstyle.semi18white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: AppColors.iconClr,
          ),
          const SizedBox(height: 12),
          Text(
            "There is no item here",
            style: AppTextstyle.blacksemif18,
          ),
        ],
      ),
    );
  }

  Widget _cartList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cartItems.length,
      itemBuilder: (context, index) {
        return _cartItemCard(
          title: cartItems[index]["title"]!,
          price: cartItems[index]["price"]!,
        );
      },
    );
  }

  Widget _cartItemCard({
    required String title,
    required String price,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.science, color: AppColors.iconClr),
          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: AppTextstyle.black700f16,
              maxLines: 2,
            ),
          ),

          Text(
            "₹ $price",
            style: AppTextstyle.black700f16,
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.close, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _totalSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Total Charges",
            style: AppTextstyle.black700f16,
          ),
          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cardBorder),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total", style: AppTextstyle.regblack16),
                Text("₹ 0", style: AppTextstyle.black700f16),
              ],
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.add, color: AppColors.buttonClr),
            label: Text(
              "Add More Tests",
              style: AppTextstyle.black700f16,
            ),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              side: BorderSide(color: AppColors.buttonClr),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
