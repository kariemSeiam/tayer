import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tagxiuser/core/widgets/custom_progress_indicator.dart';

import '../../../managers/talabat_cubit/talabat_cubit.dart';
import 'orders_list_view.dart';

class OrdersListViewBuilder extends StatefulWidget {
  const OrdersListViewBuilder({
    super.key,
  });

  @override
  State<OrdersListViewBuilder> createState() => _OrdersListViewBuilderState();
}

class _OrdersListViewBuilderState extends State<OrdersListViewBuilder> {
  @override
  void initState() {
    context
        .read<TalabatCubit>()
        .getOrdersByEmail(email: context.read<TalabatCubit>().userEmail);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TalabatCubit, TalabatState>(
      builder: (context, state) {
        if (state is GetOrdersSuccess) {
          return OrdersListView(
            orders: state.orders,
          );
        } else if (state is GetOrdersFail) {
          return Center(
            child: Text(state.errorModel.message!),
          );
        } else if (state is GetOrdersLoading) {
          return const CustomProgressIndicator();
        } else {
          return const Center(
            child: Text("Error"),
          );
        }
      },
    );
  }
}
