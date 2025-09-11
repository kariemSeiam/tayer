import 'package:flutter/material.dart';
import 'package:tagxiuser/core/helper_functions/get_order_type_title_by_value.dart';
import 'package:tagxiuser/styles/styles.dart';
import '../../../../data/models/user_order/user_order.dart';
import 'custom_details_dialog.dart';

class CustomOrderItem extends StatelessWidget {
  const CustomOrderItem({
    super.key,
    required this.order,
  });

  final UserOrder order;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: topBar,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => CustomOrderDetailsDialog(userOrder: order),
          );
        },
        title: Text(
          order.order ?? 'طلب بدون وصف',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: buttonColor, borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.all(4),
              child: Text(
                getOrderTypeTitleByValue(order.orderType ?? ''),
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.black,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
