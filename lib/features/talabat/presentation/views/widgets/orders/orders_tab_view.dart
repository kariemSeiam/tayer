import 'package:flutter/material.dart';

import 'orders_list_view_builder.dart';

class OrdersTabView extends StatelessWidget {
  const OrdersTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: OrdersListViewBuilder(),
    );
  }
}
