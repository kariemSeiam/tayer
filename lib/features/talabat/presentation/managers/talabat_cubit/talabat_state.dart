part of 'talabat_cubit.dart';

@immutable
sealed class TalabatState {}

final class TalabatInitial extends TalabatState {}

final class MakeOrderLoading extends TalabatState {}

final class MakeOrderSuccess extends TalabatState {}

final class MakeOrderFailture extends TalabatState {
  final String message;

  MakeOrderFailture({required this.message});
}

final class GetOrdersSuccess extends TalabatState {
  final List<UserOrder> orders;

  GetOrdersSuccess({required this.orders});
}

final class GetOrdersFail extends TalabatState {
  final ErrorModel errorModel;

  GetOrdersFail({required this.errorModel});
}

final class GetOrdersLoading extends TalabatState {}
