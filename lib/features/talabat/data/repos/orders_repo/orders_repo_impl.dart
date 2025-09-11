import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tagxiuser/core/errors/Error_model.dart';
import 'package:tagxiuser/core/errors/exceptions.dart';
import 'package:tagxiuser/core/services/api_keys.dart';
import 'package:tagxiuser/core/services/api_sevices.dart';
import 'package:tagxiuser/features/talabat/data/models/user_order/user_order.dart';
import 'package:tagxiuser/features/talabat/data/repos/orders_repo/orders_repo.dart';

class OrdersRepoImpl implements OrdersRepo {
  final ApiServices apiServices;

  OrdersRepoImpl({required this.apiServices});
  @override
  Future<Either<void, ErrorModel>> addOrder({required UserOrder order}) async {
    try {
      log("request");

      Response response =
          await apiServices.postData(endpoint: ApiKeys.ordersTable, data: {
        'user_name': order.userName,
        'user_email': order.userEmail,
        'user_phone_number': order.userPhoneNumber,
        'location': order.location,
        'place': order.place,
        'order_type': order.orderType,
        'order': order.order,
        'order_status': order.orderStatus,
      });
      log("request");
      log(response.data.toString());
      return const Left(null);
    } on ServerException catch (e) {
      log(e.errorModel.message.toString());
      return Right(e.errorModel);
    } catch (e) {
      log(e.toString());
      return Right(ErrorModel(message: e.toString()));
    }
  }

  @override
  Future<Either<List<UserOrder>, ErrorModel>> getOrdersByEmail(
      {required String userEmail}) async {
    try {
      Response response = await apiServices.getData(
        ApiKeys.ordersTable,
        '?user_email=eq.$userEmail',
      );
      List<dynamic> orders = response.data;
      List<UserOrder> userOrders = [];
      for (Map<String, dynamic> order in orders) {
        userOrders.add(UserOrder.fromJson(order));
      }
      log(userOrders.toString());
      return Left(userOrders);
    } on ServerException catch (e) {
      return Right(e.errorModel);
    } catch (e) {
      return Right(ErrorModel(message: e.toString()));
    }
  }
}
