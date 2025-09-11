import 'package:flutter/material.dart';

import '../../../../data/models/user_order/user_order.dart';
import 'custom_order_item.dart';

class OrdersListView extends StatelessWidget {
  const OrdersListView({
    super.key,
    required this.orders,
  });
  final List<UserOrder> orders;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        return CustomOrderItem(
          order: orders[index],
        );
      },
      itemCount: orders.length,
      separatorBuilder: (context, index) {
        return const SizedBox(
          height: 8,
        );
      },
    );
  }
}
