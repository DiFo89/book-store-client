import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/core/utils/other_utils.dart';
import 'package:book_store_client/features/order/domain/model/order_item_model.dart';
import 'package:book_store_client/features/order/domain/model/order_status.dart';
import 'package:book_store_client/features/order/presentation/widget/order_items_widget.dart';
import 'package:book_store_client/features/order/presentation/widget/order_status_widget.dart';
import 'package:book_store_client/features/order/presentation/widget/short_order_items_widget.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class OrderCardWidget extends StatefulWidget {
  final int orderId;
  final DateTime createdAt;
  final OrderStatus status;
  final double totalPrice;
  final List<OrderItemModel> items;

  const new({
    super.key,
    required this.orderId,
    required this.createdAt,
    required this.status,
    required this.totalPrice,
    required this.items,
  });

  @override
  State<OrderCardWidget> createState() => _OrderCardWidgetState();
}

class _OrderCardWidgetState extends State<OrderCardWidget>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  late final Animation<double> _rotateAnimation;
  late final Animation<double> _sizeAnimation;
  late bool _animationState;

  @override
  void initState() {
    _animationState = false;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutExpo));
    _rotateAnimation = Tween<double>(
      begin: 0,
      end: 180,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutExpo));
    _sizeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutExpo));
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _switchAnimation() {
    _animationState = !_animationState;
    if (_animationState) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: context.colors.panelBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                _switchAnimation();
              },
              child: Padding(
                padding: const EdgeInsetsGeometry.all(16),
                child: Row(
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                '${context.localization.orderCardTitle} ${widget.orderId} ',
                            style: context.textStyles.orderCardTitle,
                          ),
                          TextSpan(
                            text:
                                '${context.localization.orderCardDatePrefix} ${DateFormat('dd.MM.yyyy').format(widget.createdAt)}',
                          ),
                        ],
                      ),
                    ),

                    gapW16,
                    OrderStatusWidget(status: widget.status),
                    Spacer(),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: OtherUtils.degreesToRadians(
                            _rotateAnimation.value,
                          ),
                          child: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 22,
                            color: context.colors.orderArrow,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          horizontalSeparator(context),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${context.localization.orderSumTitle}: ',
                        style: context.textStyles.orderCardSubtitle,
                      ),
                      TextSpan(
                        text:
                            "${OtherUtils.doubleToPrice(widget.totalPrice)} ₽",
                        style: context.textStyles.orderCardSumPrice,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          horizontalSeparator(context),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Opacity(
                      opacity: 1 - _animation.value,
                      child: ShortOrderItemsWidget(items: widget.items),
                    );
                  },
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _animation.value,
                      child: SizeTransition(
                        sizeFactor: _sizeAnimation,
                        child: OrderItemsWidget(items: widget.items),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
