import 'package:flutter_riverpod/flutter_riverpod.dart';

/// true = show the "your request is accepted" banner on the sign in page.
class RequestAcceptedNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void showBanner() => state = true;

  void hideBanner() => state = false;
}
