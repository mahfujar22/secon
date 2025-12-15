import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionProvider with ChangeNotifier {
  bool _isSubscribed = false;
  CustomerInfo? _customerInfo;

  bool get isSubscribed => _isSubscribed;

  // Getter to access customerInfo
  CustomerInfo? get customerInfo => _customerInfo;

  // Update subscription status and store customer info
  void updateSubscriptionStatus({
    required bool isSubscribed,
    required CustomerInfo customerInfo,
  }) {
    _isSubscribed = true;
     //_isSubscribed = isSubscribed;

    _customerInfo = customerInfo;

    notifyListeners(); // Notify UI when subscription status or customer info changes
  }

  // Clear subscription data
  void clearSubscriptionData() {
    _isSubscribed = false;
    _customerInfo = null;
    notifyListeners();
  }
}
