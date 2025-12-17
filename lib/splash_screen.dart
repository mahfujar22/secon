import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/assets.gen.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import 'features/auth/widgets/Image_logo.dart';
import 'helpers/all_routes.dart';
import 'helpers/navigation_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
       NavigationService.navigateToUntilReplacement(Routes.logInScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: Column(
        children: [
          UIHelper.verticalSpace(208.w),
          Center(
            child: buildImageLogo(),
          ),
          UIHelper.verticalSpace(160.w),
          SvgPicture.asset(
            Assets.icons.dotsRotate,
            height: 70.h,
            width: 70.w,
          ),
          UIHelper.verticalSpaceSemiLarge,
          Text(
            'Version 1.0',
            style: TextFontStyle.textFontStyleFigtree10W600.copyWith(
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}
