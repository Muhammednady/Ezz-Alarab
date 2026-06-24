// core/services/business_notifier.dart
import 'dart:async';
import 'dart:developer';

class BusinessChangeNotifier {
  static final BusinessChangeNotifier _instance =
      BusinessChangeNotifier._internal();
  factory BusinessChangeNotifier() => _instance;
  BusinessChangeNotifier._internal();

  final _businessChangeController = StreamController<int>.broadcast();

  Stream<int> get businessChangeStream => _businessChangeController.stream;

  void notifyBusinessChanged(int businessId) {
    log("🔔 Business changed notification sent: Business ID $businessId");
    _businessChangeController.add(businessId);
  }

  void dispose() {
    _businessChangeController.close();
  }
}
