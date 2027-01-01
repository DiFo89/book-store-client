import 'package:book_store_client/features/order/domain/model/order_item_model.dart';
import 'package:material_ui/material_ui.dart';

class ShortOrderItemsWidget extends StatelessWidget {
  final List<OrderItemModel> items;
  final double imageSize;
  final double spacing;
  final Color backgroundColor;
  final double gradientWidth;

  const new({
    super.key,
    required this.items,
    this.imageSize = 80.0,
    this.spacing = 8.0,
    this.backgroundColor = Colors.white,
    this.gradientWidth = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> imageUrls = items
        .map((el) => el.book.previewUrl)
        .toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth - gradientWidth;
        final totalItemWidth = imageSize + spacing;
        final visibleCount = ((availableWidth + spacing) / totalItemWidth)
            .floor()
            .clamp(0, imageUrls.length);

        final visibleUrls = imageUrls.take(visibleCount).toList();

        return Container(
          height: imageSize,
          width: constraints.maxWidth,
          color: backgroundColor,
          child: Stack(
            children: [
              // Список картинок
              if (visibleUrls.isNotEmpty)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(visibleUrls.length, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < visibleUrls.length - 1 ? spacing : 0,
                      ),
                      child: _buildImage(visibleUrls[index]),
                    );
                  }),
                ),

              // Градиент справа
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: Container(
                  width: gradientWidth,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        backgroundColor.withValues(alpha: 0.0),
                        backgroundColor,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImage(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        url,
        width: imageSize,
        height: imageSize,
        fit: BoxFit.cover,
        // Заглушка на время загрузки
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: imageSize,
            height: imageSize,
            color: Colors.grey[200],
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        // Заглушка при ошибке
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: imageSize,
            height: imageSize,
            color: Colors.grey[300],
            child: const Icon(Icons.broken_image, color: Colors.grey),
          );
        },
      ),
    );
  }
}
