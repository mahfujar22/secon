import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/common/custom_text_field.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/common_menu_dialoge.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _birthDayTEController = TextEditingController();
  bool isChecked = false;
  @override
  void dispose() {
    super.dispose();
    _emailTEController.dispose();
    _nameTEController.dispose();
    _birthDayTEController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,

      appBar: AppBar(
        toolbarHeight: 60.h,
        elevation: 1,
        title: Text(
          "Edit Profile",
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: AppColors.c2E3227,
            fontSize: 18.sp,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(UIHelper.kDefaulutPadding()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Container(width: 100.w, height: 100.h, child: Placeholder()),
                    UIHelper.verticalSpace(12.h),
                    Text(
                      "Change Photo",
                      style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                        color: AppColors.c595C53,
                      ),
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              Text(
                "Full Name",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _nameTEController,
                hintText: 'Enter your full name',
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "Email Address",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _emailTEController,
                hintText: 'Enter your email address',
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "Date of Birth",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextFromField(
                controller: _birthDayTEController,
                hintText: 'DD/MM/YYYY',
                suffixIcon: Icons.date_range,
                suffixIconColor: AppColors.c6B6B6B,
                onSuffixTap: () {},
              ),

              UIHelper.verticalSpace(32.h),
              CustomButton(
                onTap: () {
                  CommonMenuDialog.show(
                    context,
                    text: "Profile Changed \nSuccessfully",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  );
                },
                name: "Save Change",
                textStyle: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                    .copyWith(color: AppColors.cFFFFFF),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
