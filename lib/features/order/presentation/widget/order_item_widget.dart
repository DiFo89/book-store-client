import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/core/utils/other_utils.dart';
import 'package:flutter/widgets.dart';

class OrderItemWidget extends StatelessWidget {
  final String title;
  final int id;
  final String previewUrl;
  final int quantity;
  final double price;

  const new({
    super.key,
    required this.title,
    required this.id,
    required this.previewUrl,
    required this.quantity,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              previewUrl,
              fit: BoxFit.contain,
              width: 56, // фиксируем ширину — высота подтянется под Row
            ),
          ),

          gapW8,
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.textStyles.orderCardItemTitle),
                gapH4,
                Text(
                  'id: $id',
                  style: context.textStyles.orderCardItemSubtitle,
                ),
              ],
            ),
          ),
          gapW8,
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "${context.localization.orderItemPrice}: ",
                      style: context.textStyles.orderCardItemPriceTitle,
                    ),
                    TextSpan(
                      text: "${OtherUtils.doubleToPrice(price * quantity)} ₽",
                      style: context.textStyles.orderCardItemPricevalue,
                    ),
                  ],
                ),
              ),
              gapH8,
              Text(
                '$quantity ${context.localization.orderItemPeaces} x ${OtherUtils.doubleToPrice(price)} ₽',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
