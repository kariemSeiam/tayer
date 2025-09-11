import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tagxiuser/core/features_languages.dart';
import 'package:tagxiuser/core/services/api_sevices.dart';
import 'package:tagxiuser/features/talabat/data/repos/orders_repo/orders_repo_impl.dart';
import 'package:tagxiuser/functions/functions.dart';
import 'package:tagxiuser/styles/styles.dart';

import '../managers/talabat_cubit/talabat_cubit.dart';
import 'widgets/talabat_view_body.dart';

class TalabatView extends StatelessWidget {
  const TalabatView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TalabatCubit(
        OrdersRepoImpl(apiServices: ApiServices()),
        userEmail: userDetails['email'],
      ),
      child: Directionality(
        textDirection:
            choosenLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
        child: Scaffold(
          backgroundColor: topBar,
          appBar: AppBar(
            backgroundColor: buttonColor,
            foregroundColor: topBar,
            title: Text(featuresLanguages[choosenLanguage]["talabatak"]),
          ),
          body: const TalabatViewBody(),
        ),
      ),
    );
  }
}
