import 'package:example/navigation_screen.dart';
import 'package:example/welcome.dart';
import 'package:flutter/material.dart';

import 'constants/app_constants.dart';
import 'helpers/di.dart';
import 'helpers/helper_methods.dart';
import 'helpers/post_login.dart';
import 'networks/dio/dio.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool _isLoading = true;
  bool isFirstTime = true;
  // Timer? _timer;

  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  @override
  void dispose() {
    //  _timer?.cancel();
    super.dispose();
  }

  loadInitialData() async {
    await setInitValue();

    if (appData.read(kKeyIsLoggedIn)) {
      String token = appData.read(kKeyAccessToken) ?? "";
      DioSingleton.instance.update(token);
      await performPostLoginActions();
    }
    if (!mounted) return;
    setState(() {
      //   _timer!.cancel();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const WelcomeScreen();
    } else {
      return appData.read(kKeyIsLoggedIn)
          ? const NavigationScreen()
          : const NavigationScreen();
    }
  }
}
