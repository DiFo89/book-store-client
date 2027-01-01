import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/utils/other_utils.dart';
import 'package:book_store_client/features/order/domain/model/order_item_model.dart';
import 'package:book_store_client/features/order/presentation/widget/order_item_widget.dart';
import 'package:flutter/widgets.dart';

class OrderItemsWidget extends StatelessWidget {
  final List<OrderItemModel> items;
  const new({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: OtherUtils.insertItems(
        items.map((item) {
          return OrderItemWidget(
            title: item.bookTitle,
            id: item.id,
            previewUrl: item.book.previewUrl,
            quantity: item.quantity,
            price: item.price,
          );
        }),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: horizontalSeparator(context),
        ),
      ),
    );
  }
}
