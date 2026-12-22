import 'dart:async';

import 'package:async/async.dart';
import 'package:flutter/foundation.dart';

class MultiRefreshNotifier extends ChangeNotifier {
  late final StreamGroup _group;
  late final StreamSubscription _subscription;

  MultiRefreshNotifier(List<Stream> streams) {
    _group = StreamGroup();
    for (final s in streams) {
      _group.add(s);
    }
    _subscription = _group.stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    _group.close();
    super.dispose();
  }
}
