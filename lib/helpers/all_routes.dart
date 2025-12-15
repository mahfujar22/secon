// ignore_for_file: unused_element

import 'dart:io';

import 'package:flutter/cupertino.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  static const String logInScreen = '/logIn';
  static const String signUpScreen = '/signUp';
  static const String forgetPasswordScreen = '/forget_password';
  static const String newPasswordScreen = '/new_passowrd';
  static const String otpVerifyScreen = '/otp_verify';
  // static const String home = '/home';
  static const String navigationScreen = '/nav_bar_screen';
  static const String profileScreen = '/profile_screen';
  // static const String onBordingScreen = '/onbording_screen';
  static const String howYourFreeTrialScreen = '/how_your_free_trail_screen';
  static const String archiveDetailsScreen = '/archive_details_screen';
  static const String notificationScreen = '/notification_screen';
  static const String editProfileScreen = '/edit_profile_screen';
  static const String dailyCheckInScreen = '/daily_check_in_screen';
  static const String deleteAccountScreen = '/delete_account';
  static const String pastMoodsScreen = '/past_moods';
  static const String onbordingNameFieldScreen = '/name_field_screen';
  static const String onbordingProfilePhotoUploadScreen =
      '/profile_photo_upload_screen';
  static const String onBordingSetupScreen = '/set_up_screen';
  static const String screenView = '/screen_view';
  static const String addTripScreen = '/add_trip_screen';
  static const String addArchiveScreen = '/add_archive_screen';
  static const String addTaskScreen = '/add_task_screen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      //TODO: if need to pass any argument
      // case Routes.addArchiveScreen:
      //   Map<String, dynamic> args = settings.arguments as Map<String, dynamic>;
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //         widget: AddArchiveScreen(data: args),
      //         settings: settings,
      //       )
      //       : CupertinoPageRoute(
      //         builder: (context) => AddArchiveScreen(data: args),
      //       );

      // case Routes.screenView:
      //   Map<String, dynamic> data = settings.arguments as Map<String, dynamic>;
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //         widget: ScreenView(widget: data["widget"]),
      //         settings: settings,
      //       )
      //       : CupertinoPageRoute(
      //         builder: (context) => ScreenView(widget: data["widget"]),
      //       );

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) {
          return widget;
        },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
          Widget child,
        ) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
            child: child,
          );
        },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
