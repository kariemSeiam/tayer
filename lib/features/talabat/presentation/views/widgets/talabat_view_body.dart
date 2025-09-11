import 'package:flutter/material.dart';
import 'package:tagxiuser/core/features_languages.dart';
import 'package:tagxiuser/functions/functions.dart';
import 'package:tagxiuser/styles/styles.dart';
import 'package:tagxiuser/translations/translation.dart';

import 'make_order/make_order_tab_view_consumer.dart';
import 'orders/orders_tab_view.dart';

class TalabatViewBody extends StatelessWidget {
  const TalabatViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 2,
      child: Column(
        children: [
          TabBar(
            labelColor: buttonColor,
            indicatorColor: buttonColor,
            tabs: [
              Tab(child: Text(languages[choosenLanguage]['makeRequest'])),
              Tab(child: Text(featuresLanguages[choosenLanguage]["talabatak"])),
            ],
          ),
          const Expanded(
            child: TabBarView(
              children: [
                MakeOrderTabViewConsumer(),
                OrdersTabView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
