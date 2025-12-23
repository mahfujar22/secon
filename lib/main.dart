import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:yanivash/constants/custome_theme.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/presentation/start_lesson_screen.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/wheels/wheel.dart';
import 'package:yanivash/splash_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (context, child) {
        return GetMaterialApp(
          navigatorKey: NavigationService.navigatorKey,
          onGenerateRoute: RouteGenerator.generateRoute,
          // initialRoute: Routes.settingscreen, // optional
          debugShowCheckedModeBanner: false,
          title: 'Priche',
          theme: ThemeData(
            primarySwatch: CustomTheme.kToDark,
            primaryColor: AppColors.allPrimaryColor,
            useMaterial3: false,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.cFFFFFF,
              elevation: 0,
              foregroundColor: AppColors.c000000,
            ),
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: AppColors.allPrimaryColor,
            ),
            scaffoldBackgroundColor: AppColors.cFFFFFF,
          ),

          builder: (context, widget) {
            return MediaQuery(data: MediaQuery.of(context), child: widget!);
          },
          
           home: StartLessonScreen(),
          // home: SplashScreen(),
        //  home: Wheel(),
         // home: SplashScreen(),
        );
      },
    );
  }
}
