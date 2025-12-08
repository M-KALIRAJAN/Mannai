import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mannai_user_app/constants/app_consts.dart';
import 'package:mannai_user_app/controllers/individual/individual_controller.dart';
import 'package:mannai_user_app/routing/app_router.dart';
import 'package:mannai_user_app/widgets/app_back.dart';
import 'package:mannai_user_app/widgets/buttons/primary_button.dart';
import 'package:mannai_user_app/widgets/inputs/app_text_field.dart';

class Address extends StatefulWidget {
  const Address({super.key});

  @override
  State<Address> createState() => _AddressState();
}

class _AddressState extends State<Address> {
  final controller = IndividualController();
  String selected = "Flat"; // default selected
  Widget buildType(String type, String icon) {
    final bool isSelected = selected == type;

    return GestureDetector(
      onTap: () => setState(() => selected = type),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.btn_primery : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? null
              : Border.all(color: Colors.grey.shade400, width: 1),
        ),
        child: Row(
          children: [
            Image.asset(
              icon,
              height: 24,
              width: 24,
              color: isSelected ? Colors.white : Colors.grey,
            ),
            SizedBox(width: 6),
            Text(
              type,
              style: TextStyle(
                fontSize: 15,
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(controller: controller.name, label: "Pick Location"),
        SizedBox(height: 15),
        Image.asset("assets/images/map.png", height: 84),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildType("Flat", 'assets/icons/Flat.png'),
            buildType("Villa", 'assets/icons/villa.png'),
            buildType("Office", 'assets/icons/office.png'),
          ],
        ),
        SizedBox(height: 15),
        AppTextField(controller: controller.name, label: "Enter Your ity/Area"),
        SizedBox(height: 15),
        AppTextField(
          controller: controller.name,
          label: "Enter Your Building*",
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: AppTextField(
                controller: controller.name,
                label: "Enter Apt No*",
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: AppTextField(
                controller: controller.name,
                label: "Enter Floor No*",
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: "Gender*",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: const Color.fromARGB(255, 164, 26, 26),
                width: 1,
              ),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: "Male", child: Text("Male")),
            DropdownMenuItem(value: "Female", child: Text("Female")),
            DropdownMenuItem(value: "Other", child: Text("Other")),
          ],
          onChanged: (value) {},
        ),
        SizedBox(height: 20),
        AppButton(
          text: "Sign UP",
          onPressed: () {
            context.push(RouteNames.accountverfy);
          },
          color: AppColors.btn_primery,
          width: double.infinity,
        ),
      ],
    );
  }
}
