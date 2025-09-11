import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tagxiuser/core/features_languages.dart';
import 'package:tagxiuser/features/talabat/presentation/managers/talabat_cubit/talabat_cubit.dart';
import 'package:tagxiuser/functions/functions.dart';
import 'package:tagxiuser/styles/styles.dart';

class OrderTypeDropDownMenu extends StatefulWidget {
  const OrderTypeDropDownMenu({super.key});

  @override
  State<OrderTypeDropDownMenu> createState() => _OrderTypeDropDownMenuState();
}

class _OrderTypeDropDownMenuState extends State<OrderTypeDropDownMenu> {
  String? selectedPlaceType; // القيمة الافتراضية

  final List<DropdownMenuItem<String>> orderTypeDropDownMenuItems = const [
    DropdownMenuItem(
      value: "Supermarket",
      child: Text("سوبر ماركت", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "Butchery",
      child: Text("جزارة", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "SpiceShop",
      child: Text("عطارة", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "Bakery",
      child: Text("مخبز", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "Pharmacy",
      child: Text("صيدلية", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "ClothingStore",
      child: Text("محل ملابس", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "HouseholdProducts",
      child: Text("منتجات منزلية", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "Electronics",
      child: Text("أدوات كهربائية", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "Others",
      child: Text("اخري", style: TextStyle(color: Colors.black)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          featuresLanguages[choosenLanguage]["orderType"],
          style: TextStyle(fontSize: sixteen * scrwidth),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: offline),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: selectedPlaceType,
              items: orderTypeDropDownMenuItems,
              onChanged: (value) {
                setState(() {
                  selectedPlaceType = value;
                  context.read<TalabatCubit>().orederType = value!;
                });
              },
              hint: Text(featuresLanguages[choosenLanguage]["orderType"],
                  style: TextStyle(color: offline)),
              dropdownColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
