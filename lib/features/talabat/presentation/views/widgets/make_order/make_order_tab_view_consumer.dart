import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tagxiuser/core/widgets/custom_progress_indicator.dart';

import '../../../managers/talabat_cubit/talabat_cubit.dart';
import 'make_order_tab_view.dart';

class MakeOrderTabViewConsumer extends StatelessWidget {
  const MakeOrderTabViewConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    TalabatCubit cubit = context.read<TalabatCubit>();
    return BlocConsumer<TalabatCubit, TalabatState>(
      listener: (context, state) {
        if (state is MakeOrderSuccess) {
          Navigator.pop(context);
        } else {}
      },
      builder: (context, state) {
        return state is MakeOrderLoading
            ? const CustomProgressIndicator()
            : MakeOrderTabView(cubit: cubit);
      },
    );
  }
}
