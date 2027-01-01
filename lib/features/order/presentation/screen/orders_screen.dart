import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/core/utils/other_utils.dart';
import 'package:book_store_client/core/widget/default_loader_widget.dart';
import 'package:book_store_client/core/widget/screen_widget.dart';
import 'package:book_store_client/features/order/presentation/bloc/order_bloc.dart';
import 'package:book_store_client/features/order/presentation/bloc/order_event.dart';
import 'package:book_store_client/features/order/presentation/bloc/order_state.dart';
import 'package:book_store_client/features/order/presentation/widget/order_card_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

class OrdersScreen extends StatelessWidget {
  static String subRouteName = 'order_screen';
  static String routeName = '/$subRouteName';

  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenWidget(
      title: context.localization.ordersScreenTitle,
      subtitle: context.localization.ordersScreenSubtitle,
      child: SizedBox(
        width: double.infinity,
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) {
                return GetIt.I<OrderBloc>()..add(OrderEventFetch());
              },
            ),
          ],
          child: BlocBuilder<OrderBloc, OrderState>(
            builder: (context, state) {
              if (state is OrderStateWithData) {
                if (state.orders == null) {
                  return Center(child: DefaultLoaderWidget());
                }
                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: OtherUtils.insertItems(
                      state.orders!.map(
                        (el) => OrderCardWidget(
                          orderId: el.id,
                          createdAt: el.createdAt,
                          status: el.status,
                          totalPrice: el.totalAmount,
                          items: el.items,
                        ),
                      ),
                      gapH16,
                    ),
                  ),
                );
              }
              return Center(child: DefaultLoaderWidget());
            },
          ),
        ),
      ),
    );
  }
}
