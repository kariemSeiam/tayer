import 'package:flutter/material.dart';
import 'package:tagxiuser/core/helper_functions/get_order_type_title_by_value.dart';
import 'package:tagxiuser/core/helper_functions/get_place_by_value.dart';
import 'package:tagxiuser/features/talabat/data/models/user_order/user_order.dart';
import 'package:tagxiuser/functions/functions.dart';

class CustomOrderDetailsDialog extends StatelessWidget {
  const CustomOrderDetailsDialog({super.key, required this.userOrder});
  final UserOrder userOrder;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          choosenLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'تفاصيل الطلب',
          style: TextStyle(color: Colors.red),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailItem('الاسم:', userOrder.userName),
              _buildDetailItem('الإيميل:', userOrder.userEmail),
              _buildDetailItem('رقم التليفون:', userOrder.userPhoneNumber),
              _buildDetailItem('الموقع:', userOrder.location),
              _buildDetailItem('المكان:', getPlaceByValue(userOrder.place)),
              _buildDetailItem(
                  'نوع الطلب:', getOrderTypeTitleByValue(userOrder.orderType)),
              _buildDetailItem('الطلب:', userOrder.order),
              _buildDetailItem('حالة الطلب:', userOrder.orderStatus),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'إغلاق',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 16.0, color: Colors.black),
          children: [
            TextSpan(
              text: title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.red),
            ),
            TextSpan(
              text: ' ${value ?? "غير محدد"}',
            ),
          ],
        ),
      ),
    );
  }
}
