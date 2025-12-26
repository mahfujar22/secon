import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:yanivash/features/auth/presentation/OTP_verification_screen.dart';
import 'package:yanivash/features/auth/presentation/login_screen.dart';
import 'package:yanivash/features/auth/presentation/new_password_screen.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/change_password.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/edit_profile.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/privacy_policy.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/terms_conditions.dart';
import 'package:yanivash/features/school_and_class_part/presentation/add_your_school_screen.dart';
import 'package:yanivash/features/school_and_class_part/presentation/chose_your_role_screen.dart';
import 'package:yanivash/features/school_and_class_part/presentation/create_your_class_screen.dart';
import 'package:yanivash/features/school_and_class_part/presentation/email_verification_screen.dart';
import 'package:yanivash/features/school_and_class_part/presentation/set_up_password.dart';
import 'package:yanivash/features/school_and_class_part/presentation/signUp_screen.dart';
import 'package:yanivash/features/settings/presentation/setting_screen.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/presentation/create_new_group_screen.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/presentation/edit_spical_button_screen.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/presentation/ongoing_timer.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/presentation/previously_setup_groups.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/presentation/settings_screen.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/presentation/timer_setup_dialog_screen.dart';

import '../features/auth/presentation/forgot_password_screen.dart';
import '../features/teacher_ongoing_lesson_part/presentation/edit_adjust_value_screen.dart';
import '../features/teacher_ongoing_lesson_part/presentation/edit_eitan_value_screen.dart';
import '../features/teacher_ongoing_lesson_part/presentation/ongoing_lesson_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/school_and_class_part/presentation/add_student_screen.dart';
import '../features/school_and_class_part/presentation/join_class_screen.dart';
import '../features/school_and_class_part/presentation/pending_screen.dart' show PendingScreen;

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  // ################## Auth User ##################
  static const String logInScreen = '/logInScreen';
  static const String forgetPassScreen = '/forgetPassScreen';
  static const String setPasswordScreen = '/setPasswordScreen';
  static const String oTPInputScreen = '/oTPInputScreen';

  // ################## School and class Information ##################
  static const String signUpScreen = '/signUpScreen';
  static const String emailVerification = '/emailVerification';
  static const String setUpPassword = '/setUpPassword';
  static const String addYourSchool = '/addYourSchool';
  static const String choseYourRole = '/choseYourRole';
  static const String createYourSchool = '/createYourSchool';
  static const String settingscreen = '/settingscreen';


  // ################## Teacher ongoing Lesson part ##################
  static const String ongoingLesson = '/ongoingLesson';
  static const String joinClass = '/joinClass';
  static const String pendingClass = '/pendingClass';
  static const String addStudents = '/addStudents';
  
  static const String editEitanValue = '/editEitanValue';
  static const String editAdjustValue = '/editAdjustValue';
  static const String editSpicalButtonScreen = '/editSpicalButtonScreen';
  static const String ongoingTimer = '/ongoingTimer';
  static const String previouslySetupGroups = '/previouslySetupGroups';
  static const String timerSetUpDialog = '/timerSetUpDialog';
  static const String createNewGroupScreen = '/createNewGroupScreen';
  static const String settingScreen = '/settingScreen';


 // ################## HomeScreen Setting Menue ##################
static const String homeScreen = '/homeScreen';
  static const String EditProfile = '/EditProfile';
  static const String PrivacyPolicy = '/PrivacyPolicy';
  static const String TermsConditions = '/TermsConditions';
  static const String ChangePassword = '/ChangePassword';

}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // ################## Auth User ##################
      case Routes.logInScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: LogInScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => LogInScreen());

      case Routes.forgetPassScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ForgotPasswordScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => ForgotPasswordScreen());

      case Routes.oTPInputScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: OTPVerificationScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => OTPVerificationScreen());

      case Routes.setPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NewPasswordScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => NewPasswordScreen());

      // ################## School and class Information ##################

      case Routes.signUpScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SignUpScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SignUpScreen());

      case Routes.emailVerification:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EmailVerificationScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => EmailVerificationScreen(),
              );

      case Routes.setUpPassword:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: SetUpPasswordScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => SetUpPasswordScreen());

      case Routes.addYourSchool:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddYourSchoolScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => AddYourSchoolScreen());

      case Routes.choseYourRole:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ChoseYourRoleScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => ChoseYourRoleScreen());

      case Routes.createYourSchool:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateYourSchoolScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => CreateYourSchoolScreen(),
              );
     


// ################## Teacher ongoing Lesson part ##################
case Routes.ongoingLesson:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget: OngoingLessonScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) => OngoingLessonScreen());

case Routes.editAdjustValue:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget: EditAdjustedValuesScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) => EditAdjustedValuesScreen());

case Routes.editEitanValue:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  EditEitanValuesScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) => EditEitanValuesScreen());

case Routes.joinClass:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget: JoinClassScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) => JoinClassScreen());

case Routes.pendingClass:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  PendingScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  PendingScreen());

case Routes.addStudents:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  AddStudentScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  AddStudentScreen());




case Routes.editSpicalButtonScreen:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  EditSpicalButtonScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  EditSpicalButtonScreen());

case Routes.ongoingTimer:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  OngoingTimerScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  OngoingTimerScreen());



 // ################## HomeScreen Setting Menue ##################
      case Routes.homeScreen:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  HomeScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  HomeScreen());

 case Routes.EditProfile:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: EditProfile(), settings: settings)
            : CupertinoPageRoute(builder: (context) => EditProfile());
    case Routes.settingscreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SettingScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SettingScreen());
    case Routes.PrivacyPolicy:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: PrivacyPolicy(), settings: settings)
            : CupertinoPageRoute(builder: (context) => PrivacyPolicy());
    case Routes.TermsConditions:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: TermsConditions(), settings: settings)
            : CupertinoPageRoute(builder: (context) => TermsConditions());
    case Routes.ChangePassword:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ChangePassword(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ChangePassword());
        

case Routes.previouslySetupGroups:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  PreviouslySetupGroups(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  PreviouslySetupGroups());


case Routes.timerSetUpDialog:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  TimerSetupDialog(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  TimerSetupDialog());

case Routes.createNewGroupScreen:
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget:  CreateNewGroupScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) =>  CreateNewGroupScreen());

case Routes.settingScreen :
  return Platform.isAndroid
      ? _FadedTransitionRoute(widget: SettingsScreen(), settings: settings)
      : CupertinoPageRoute(builder: (context) => SettingsScreen());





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
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return widget;
            },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder:
            (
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
















