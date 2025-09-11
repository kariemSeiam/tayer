import 'package:dartz/dartz.dart';
import 'package:tagxiuser/core/errors/Error_model.dart';
import 'package:tagxiuser/features/talabat/data/models/user_order/user_order.dart';

abstract class OrdersRepo {
  Future<Either<void, ErrorModel>> addOrder({required UserOrder order});
  Future<Either<List<UserOrder>, ErrorModel>> getOrdersByEmail({
    required String userEmail,
  });
}
