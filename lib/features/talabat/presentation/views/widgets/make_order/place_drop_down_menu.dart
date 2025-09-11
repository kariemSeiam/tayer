import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tagxiuser/core/features_languages.dart';
import 'package:tagxiuser/features/talabat/presentation/managers/talabat_cubit/talabat_cubit.dart';
import 'package:tagxiuser/functions/functions.dart';
import 'package:tagxiuser/styles/styles.dart';

class PlaceDropDownMenu extends StatefulWidget {
  const PlaceDropDownMenu({super.key});

  @override
  State<PlaceDropDownMenu> createState() => _PlaceDropDownMenuState();
}

class _PlaceDropDownMenuState extends State<PlaceDropDownMenu> {
  String? selectedPlace;

  final List<DropdownMenuItem<String>> placesDropDownMenuItems = const [
    DropdownMenuItem(
      value: "Zahraa",
      child: Text("الزهراء", style: TextStyle(color: Colors.black)),
    ),
    DropdownMenuItem(
      value: "Akhmin",
      child: Text("اخميم", style: TextStyle(color: Colors.black)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          featuresLanguages[choosenLanguage]["place"],
          style: TextStyle(fontSize: sixteen * scrwidth),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: offline),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: selectedPlace,
              items: placesDropDownMenuItems,
              onChanged: (value) {
                setState(() {
                  log(value.toString());
                  selectedPlace = value;
                  context.read<TalabatCubit>().placeToOrederTo = value!;
                });
              },
              hint: Text(featuresLanguages[choosenLanguage]["place"],
                  style: TextStyle(color: offline)),
              dropdownColor: Colors.white, // ✅ أضف دي
            ),
          ),
        ),
      ],
    );
  }
}
