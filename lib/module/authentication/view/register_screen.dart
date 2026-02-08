import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:epathosoft/core/widgets/customappbar.dart';
import 'package:epathosoft/module/authentication/view/registerby_mpin.dart';
import 'package:epathosoft/module/authentication/widgets/register_textfield.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameC = TextEditingController();
  final mobileC = TextEditingController();
  final emailC = TextEditingController();
  final dobC = TextEditingController();
  final addressC = TextEditingController();
  final cityC = TextEditingController();
  final stateC = TextEditingController();
  final pincodeC = TextEditingController();
  final localityC = TextEditingController();
  final houseC = TextEditingController();
  final landmarkC = TextEditingController();
  File? profileImage;
  final ImagePicker picker = ImagePicker();

  String selectedGender = "Male";
  int selectedAddressType = 0; 
  Future pickFromCamera() async {
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

  Future pickFromGallery() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: Customappbar(title: "Register"),
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFEAF3FF),
            Colors.white,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const SizedBox(height: 10),

            GestureDetector(
              onTap: () => showImagePickerSheet(),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.white,
                      backgroundImage:
                          profileImage != null ? FileImage(profileImage!) : null,
                      child: profileImage == null
                          ? const Icon(Icons.person, size: 45)
                          : null,
                    ),
                    Positioned(
                      right: 4,
                      bottom: 4,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: const Color(0xFF1A73E8),
                        child: const Icon(Icons.edit, size: 14, color: Colors.white),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 6),
                  )
                ],
              ),
              child: Column(
                children: [

                  RegisterTextfield(
                    labelText: "Name",
                    textHint: "Enter name",
                    controller: nameC,
                  ),

                  RegisterTextfield(
                    labelText: "Mobile",
                    textHint: "Enter mobile",
                    controller: mobileC,
                    keyboardType: TextInputType.phone,
                  ),

                  RegisterTextfield(
                    labelText: "Email",
                    textHint: "Enter email",
                    controller: emailC,
                  ),

                  dobField(),

                  DropdownButtonFormField<String>(
                    value: selectedGender,
                    items: ["Male", "Female", "Other"]
                        .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ))
                        .toList(),
                    onChanged: (v) {
                      setState(() {
                        selectedGender = v!;
                      });
                    },
                    decoration: _inputDecoration("Gender"),
                  ),

                  const SizedBox(height: 8),

                  RegisterTextfield(
                    labelText: "House No",
                    textHint: "Enter house number",
                    controller: houseC,
                  ),

                  RegisterTextfield(
                    labelText: "Locality",
                    textHint: "Enter locality",
                    controller: localityC,
                  ),

                  RegisterTextfield(
                    labelText: "Landmark",
                    textHint: "Enter landmark",
                    controller: landmarkC,
                  ),

                  RegisterTextfield(
                    labelText: "City",
                    textHint: "Enter city",
                    controller: cityC,
                  ),

                  RegisterTextfield(
                    labelText: "State",
                    textHint: "Enter state",
                    controller: stateC,
                  ),

                  RegisterTextfield(
                    labelText: "Pincode",
                    textHint: "Enter pincode",
                    controller: pincodeC,
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      addressTypeButton(0, Icons.home, "Home"),
                      addressTypeButton(1, Icons.business, "Office"),
                      addressTypeButton(2, Icons.location_on, "Other"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A73E8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RegisterbyMpin()),
                  );
                },
                child: const Text("SAVE", style: AppTextstyle.white700f16),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    ),
  );
}
InputDecoration _inputDecoration(String label) {
  return InputDecoration(
    labelText: label,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: Color(0xFF1A73E8)),
    ),
  );
}


  Widget dobField() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: dobC,
        readOnly: true,
        decoration: InputDecoration(
          labelText: "DOB",
          hintText: "Select Date of Birth",
          hintStyle: AppTextstyle.Grey16w500,
          labelStyle: AppTextstyle.black14,
          suffixIcon: const Icon(Icons.calendar_today),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Color(0xFF1A73E8), width: 1.5),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide:  const BorderSide(color: Color(0xFF1A73E8), width: 1.5),
          ),
        ),
        onTap: () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime(2000),
            firstDate: DateTime(1950),
            lastDate: DateTime.now(),
          );

          if (pickedDate != null) {
            setState(() {
              dobC.text =
                  "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
            });
          }
        },
      ),
    );
  }

  Widget addressTypeButton(int index, IconData icon, String title) {
    bool isSelected = selectedAddressType == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedAddressType = index;
        });
      },
      child: Container(
        width: 90,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? Colors.green : Colors.grey),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.green : Colors.grey),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }

  void showImagePickerSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Camera"),
                onTap: () {
                  Navigator.pop(context);
                  pickFromCamera();
                },
              ),

              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Gallery"),
                onTap: () {
                  Navigator.pop(context);
                  pickFromGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
