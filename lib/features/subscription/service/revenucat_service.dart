// // ignore_for_file: use_build_context_synchronously

// import 'dart:developer';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:purchases_flutter/purchases_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
// import '../../../common_widgets/custom_toast.dart';
// import '../../../constants/app_constants.dart';
// import '../../../helpers/di.dart';
// import '../../../helpers/navigation_service.dart';
// import '../../../helpers/url_lunch.dart';
// import '../../../provider/subscription_provider.dart';

// class RevenueCatService {
//   // Singleton instance
//   static final RevenueCatService _instance = RevenueCatService._internal();

//   // Private constructor
//   RevenueCatService._internal();
//   bool _isPaywallOpen = false;

//   // Factory constructor
//   static RevenueCatService get instance => _instance;

//   // Configure the RevenueCat SDK
//   Future<void> configureSDK() async {
//     final context = NavigationService.navigatorKey.currentContext!;
//     PurchasesConfiguration? configuration;
//     //paywall presentaion style full screen

//     if (Platform.isAndroid) {
//       configuration =
//           PurchasesConfiguration(googleApiKey)
//             ..appUserID = appData.read(kKeyUserID).toString()
//             ..purchasesAreCompletedBy =
//                 const PurchasesAreCompletedByRevenueCat();
//     } else if (Platform.isIOS) {
//       configuration =
//           PurchasesConfiguration(appleApiKey)
//             ..appUserID = appData.read(kKeyUserID).toString()
//             ..purchasesAreCompletedBy =
//                 const PurchasesAreCompletedByRevenueCat();
//     }

//     if (configuration != null) {
//       await Purchases.configure(configuration);
//       try {
//         await Purchases.logOut();
//         log(
//           "App User ID: ${appData.read(kKeyUserID).toString()}",
//         ); // Add these lines for better debugging
//         await Purchases.invalidateCustomerInfoCache();
//         Purchases.setLogLevel(LogLevel.debug);
//         LogInResult result = await Purchases.logIn(
//           appData.read(kKeyUserID).toString(),
//         );
//         log("Customer Info: ${result.customerInfo.toString()}");
//         log(result.customerInfo.entitlements.active.toString());

//         // Update the subscription status in the provider with customer info
//         _updateSubscriptionStatus(result.customerInfo, context);
//       } catch (e) {
//         log("Error logging in: $e");
//       }
//     }
//   }

//   // Present Paywall and Handle Purchase
//   Future<void> presentPaywallAndPurchase(BuildContext context) async {
//     if (_isPaywallOpen) {
//       log("Paywall is already open, skipping duplicate call");
//       return;
//     }
//     try {
//       _isPaywallOpen = true;

//       final paywallResult = await RevenueCatUI.presentPaywall();
//       log("Purchase result  ======== $paywallResult =======");

//       // Listen for customer info updates after purchase
//       Purchases.addCustomerInfoUpdateListener((customerInfo) {
//         _updateSubscriptionStatus(customerInfo, context);
//       });
//     } catch (e) {
//       log("Error presenting paywall $e");
//     } finally {
//       _isPaywallOpen = false;
//     }
//   }

//   // Handle subscription status updates based on entitlement and customer info
//   void _updateSubscriptionStatus(
//     CustomerInfo customerInfo,
//     BuildContext context,
//   ) {
//     // Get the entitlement from the customer's info
//     EntitlementInfo? entitlement = customerInfo.entitlements.all[entitlementID];

//     // Check if entitlement is active
//     bool isSubscribed = entitlement?.isActive ?? false;

//     // Update the subscription status in the provider with customer info
//     final provider = Provider.of<SubscriptionProvider>(context, listen: false);

//     provider.updateSubscriptionStatus(
//       isSubscribed: isSubscribed,
//       customerInfo: customerInfo,
//     );

//     // Optionally update the UI based on subscription status
//     if (isSubscribed) {
//       log("User has a premium subscription.");
//     } else {
//       log("User is on the free tier.");
//     }
//   }

//   // Restore Purchases for the current user (if they have been made previously)
//   Future<void> restorePurchases(BuildContext context) async {
//     try {
//       await Purchases.restorePurchases();
//       log("Purchases restored successfully");

//       // Check the active subscriptions after restoring purchases
//       Purchases.addCustomerInfoUpdateListener((customerInfo) {
//         _updateSubscriptionStatus(customerInfo, context);
//       });
//     } catch (e) {
//       log("Error restoring purchases: $e");
//       customToastMessage("Error", "Failed to restore purchases.");
//     }
//   }

//   Future<void> cancelSubscription(BuildContext context) async {
//     try {
//       // 1. Check active subscription first
//       CustomerInfo customerInfo = await Purchases.getCustomerInfo();
//       bool isSubscribed =
//           customerInfo.entitlements.all[entitlementID]?.isActive ?? false;

//       if (!isSubscribed) {
//         log("No active subscription to cancel.");
//         return;
//       }

//       // 2. Open native subscription management
//       if (Platform.isIOS) {
//         // iOS: Deep link to App Store subscription management
//         const url = 'itms-apps://apps.apple.com/account/subscriptions';

//         urlLunch(url);
//       } else if (Platform.isAndroid) {
//         // Android: Deep link to Google Play subscription management
//         const url = 'https://play.google.com/store/account/subscriptions';
//         urlLunch(url);
//       }

//       // 3. Listen for updates (optional)
//       Purchases.addCustomerInfoUpdateListener((updatedInfo) {
//         _updateSubscriptionStatus(updatedInfo, context);
//       });
//     } catch (e) {
//       log("Error redirecting to subscription management: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Please manage subscriptions in your device settings."),
//         ),
//       );
//     }
//   }
// }
