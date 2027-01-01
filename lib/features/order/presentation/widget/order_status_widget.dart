import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/features/order/domain/model/order_status.dart';
import 'package:material_ui/material_ui.dart';

class OrderStatusWidget extends StatelessWidget {
  final OrderStatus status;
  const new({super.key, required this.status});

  ({Color color, IconData icon, String name}) _getStatusStyleFromStatus(
    BuildContext context,
    OrderStatus status,
  ) {
    return switch (status) {
      OrderStatus.newer => (
        color: context.colors.orderStatusNew,
        icon: Icons.fiber_new,
        name: context.localization.orderStatusNew,
      ),
      OrderStatus.paid => (
        color: context.colors.orderStatusPaid,
        icon: Icons.paid,
        name: context.localization.orderStatusPaid,
      ),
      OrderStatus.shipped => (
        color: context.colors.orderStatusShipped,
        icon: Icons.local_shipping,
        name: context.localization.orderStatusShipped,
      ),
      OrderStatus.delievered => (
        color: context.colors.orderStatusDelievered,
        icon: Icons.check_circle,
        name: context.localization.orderStatusDelievered,
      ),
      OrderStatus.canceled => (
        color: context.colors.orderStatusCanceled,
        icon: Icons.cancel,
        name: context.localization.orderStatusCanceled,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = _getStatusStyleFromStatus(context, status);
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: style.color.withValues(alpha: 0.15),
      ),
      child: Padding(
        padding: const EdgeInsetsGeometry.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(style.icon, size: 16, color: style.color),
            gapW8,
            Text(
              style.name,
              style: context.textStyles.orderCardStatus.copyWith(
                color: style.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
