import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tagxiuser/core/errors/Error_model.dart';
import 'package:tagxiuser/features/talabat/data/repos/orders_repo/orders_repo_impl.dart';

import '../../../data/models/user_order/user_order.dart';

part 'talabat_state.dart';

class TalabatCubit extends Cubit<TalabatState> {
  TalabatCubit(
    this.ordersRepo, {
    required this.userEmail,
  }) : super(TalabatInitial());
  final OrdersRepoImpl ordersRepo;
  final String userEmail;
  TextEditingController userName = TextEditingController();
  TextEditingController userPhoneNumber = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController order = TextEditingController();
  String? placeToOrederTo;
  String? orederType;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Future<void> addOrder() async {
    emit(MakeOrderLoading());
    var ans = await ordersRepo.addOrder(
        order: UserOrder(
      location: location.text,
      order: order.text,
      orderStatus: "بدائي",
      orderType: orederType,
      place: placeToOrederTo,
      userEmail: userEmail,
      userName: userName.text,
      userPhoneNumber: userPhoneNumber.text,
    ));
    ans.fold(
      (success) {
        log(MakeOrderSuccess().toString());
        emit(MakeOrderSuccess());
      },
      (fail) {
        log(MakeOrderSuccess().toString());
        emit(
          MakeOrderFailture(
            message: fail.message.toString(),
          ),
        );
      },
    );
  }

  Future<void> getOrdersByEmail({
    required String email,
  }) async {
    emit(GetOrdersLoading());
    var result = await ordersRepo.getOrdersByEmail(userEmail: userEmail);
    result.fold(
      (success) {
        emit(GetOrdersSuccess(orders: success));
      },
      (fail) {
        emit(GetOrdersFail(errorModel: fail));
      },
    );
  }
}
