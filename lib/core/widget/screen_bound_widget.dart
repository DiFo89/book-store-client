import 'package:flutter/widgets.dart';

class ScreenBoundWidget extends StatelessWidget {
  final Widget child;
  const new({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 900),
          child: child,
        ),
      ),
    );
  }
}
