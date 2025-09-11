import 'package:flutter/material.dart';
import 'package:tagxiuser/core/features_languages.dart';
import 'package:tagxiuser/features/talabat/presentation/views/widgets/make_order/order_type_drop_down_menu.dart';
import 'package:tagxiuser/functions/functions.dart';

import '../../../managers/talabat_cubit/talabat_cubit.dart';
import 'custom_text_field.dart';
import 'place_drop_down_menu.dart';

class MakeOrderFormFields extends StatelessWidget {
  const MakeOrderFormFields({
    super.key,
    required this.cubit,
  });

  final TalabatCubit cubit;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Form(
        key: cubit.formKey,
        child: Column(
          children: [
            CustomTextField(
              hintTitle: featuresLanguages[choosenLanguage]["name"],
              controller: cubit.userName,
            ),
            const SizedBox(
              height: 16,
            ),
            CustomTextField(
              hintTitle: featuresLanguages[choosenLanguage]["phoneNumber"],
              controller: cubit.userPhoneNumber,
              textInputType: const TextInputType.numberWithOptions(),
            ),
            const SizedBox(
              height: 16,
            ),
            CustomTextField(
              hintTitle: featuresLanguages[choosenLanguage]["location"],
              controller: cubit.location,
            ),
            const SizedBox(
              height: 16,
            ),
            const PlaceDropDownMenu(),
            const SizedBox(
              height: 16,
            ),
            const OrderTypeDropDownMenu(),
            const SizedBox(
              height: 16,
            ),
            CustomTextField(
              hintTitle: featuresLanguages[choosenLanguage]["order"],
              controller: cubit.order,
              numberOfLines: 3,
            ),
            const SizedBox(
              height: 16,
            ),
          ],
        ),
      ),
    );
  }
}
