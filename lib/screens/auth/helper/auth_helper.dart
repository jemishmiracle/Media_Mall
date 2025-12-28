import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:media_mall/constants/image_path.dart';
import 'package:media_mall/custom_elements/custom_elements.dart';

class TextAndTextFiledWidget extends StatelessWidget {
  String title,hint;
  TextEditingController controller;
  String? Function(String?)? validator;
  TextAndTextFiledWidget({super.key,this.title = '',required this.controller,this.hint = '',this.validator,});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: title,
            color: CustomColors.textColor9,
            fontWeight: FontWeight.w500,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: CustomTextField(
              controller: controller,
              validator: validator,
              hint: hint,
            ),
          ),
        ],
      ),
    );
  }
}

class PasswordTextFiledWidget extends StatelessWidget {
  String title,hint;
  TextEditingController controller;
  String? Function(String?)? validator;
  Widget? suffixIcon;
  bool obscureText;
  PasswordTextFiledWidget({
    super.key,this.title = '',
    required this.controller,
    this.validator,this.suffixIcon,
    this.obscureText = true,this.hint = '',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: title,
            color: CustomColors.textColor9,
            fontWeight: FontWeight.w500,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: CustomTextField(
              obscureText: obscureText,
              controller: controller,
              hint: hint,
              validator: validator,
              suffixIcon: suffixIcon,
            ),
          ),
        ],
      ),
    );
  }
}

class LinkAuthWidget extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return InkWell(
          onTap: () {},
          child: CustomText(
            text: 'Skip Login',
            color: CustomColors.primary,
            textDecoration: TextDecoration.underline,
          ),
      );
  }
}

class TopTitleTextWidget extends StatelessWidget {
  String title,text;
  TopTitleTextWidget({super.key,this.title = '',this.text = ''});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0,bottom: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: title,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: CustomText(
              text: text,
              fontSize: 14,
              color: CustomColors.textColor4,
            ),
          ),
        ],
      ),
    );
  }
}

class AuthBottomWidget extends StatelessWidget {
  Widget child;
  AuthBottomWidget({super.key,required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      fit: StackFit.expand,
      children: [
        Align(
          alignment: Alignment.bottomCenter,
          child: SvgPicture.asset(
            ImagePath.mediaMallLogo,
            fit: BoxFit.cover,
            height: Get.mediaQuery.padding.top + 200.0,
            width: double.infinity,
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: child,
        ),
      ],
    );
  }
}

class AuthTopWidget extends StatelessWidget {
  AuthTopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 122,
      width: double.infinity,
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.0),bottomRight: Radius.circular(20.0)),
         ),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomText(
                text: 'Welcome To',
                color: CustomColors.primary,
            ),
            CustomAssetsImage(
                imagePath: ImagePath.mediaMallLogo,
                fit: BoxFit.cover,
                height: 100,width: 200,
            )
          ],
        ),
    );
  }
}

class LoginSignUp extends StatelessWidget {
  const LoginSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTitle(
            title: 'LOGIN/SIGNUP',
            fontColor: CustomColors.primary,
        ),
        CustomText(
            text: 'If you are not registered, your registration process will start automatically after OTP verified',
            color: CustomColors.grey,
            maxLines: 2,
            textAlign: TextAlign.center,
        )
      ],
    );
  }
}


