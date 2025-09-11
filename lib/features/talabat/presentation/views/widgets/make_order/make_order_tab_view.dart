import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:tagxiuser/functions/functions.dart';
import 'package:tagxiuser/translations/translation.dart';

import '../../../managers/talabat_cubit/talabat_cubit.dart';
import 'custom_button.dart';
import 'make_order_form_fields.dart';

class MakeOrderTabView extends StatelessWidget {
  const MakeOrderTabView({
    super.key,
    required this.cubit,
  });

  final TalabatCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Expanded(
            child: MakeOrderFormFields(cubit: cubit),
          ),
          CustomContainerButton(
            text: languages[choosenLanguage]['makeRequest'],
            onTap: () async {
              if (cubit.formKey.currentState!.validate()) {
                await cubit.addOrder();
                // log('valid');
              } else {
                log("dont't valid");
              }
            },
          )
        ],
      ),
    );
  }
}
