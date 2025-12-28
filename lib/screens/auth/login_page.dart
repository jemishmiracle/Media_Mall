import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_mall/constants/image_path.dart';
import 'package:media_mall/controller/auth_controller.dart';
import 'package:media_mall/custom_elements/custom_elements.dart';
import 'package:media_mall/route/routes.dart';
import 'package:media_mall/screens/auth/helper/auth_helper.dart';
import 'package:media_mall/utils/utils.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  AuthController authController = Get.put(AuthController());
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: AuthBottomWidget(
      //     child: Form(
      //       key: formKey,
      //       child: ListView(
      //         shrinkWrap: true,
      //         padding: const EdgeInsets.all(20),
      //         children: [
      //           Padding(
      //               padding: const EdgeInsets.only(bottom: 50.0,top: 70.0),
      //               child: Image.asset(
      //                 ImagePath.packSendLogo,
      //                 height: 130.0,width: 130.0,
      //               ),
      //           ),
      //           TextAndTextFiledWidget(
      //             controller: authController.emailController,
      //             title: "Email",
      //             hint: 'Enter email',
      //             validator: (value) {
      //               if(!Utils.isValidEmail(value)){
      //                 return "Enter valid email";
      //               }
      //               return null;
      //             },
      //           ),
      //           Obx(() => PasswordTextFiledWidget(
      //             controller: authController.passwordController,
      //             obscureText: authController.passVisibility.value,
      //             hint: 'Enter password',
      //             validator: (value) {
      //               if(value!.length < 6 && value.isEmpty){
      //                 return "Password should contain at least 6 characters.";
      //               }
      //               return null;
      //             },
      //             suffixIcon: IconButton(
      //               onPressed: () {
      //                 authController.passVisibility.value = !authController.passVisibility.value;
      //               },
      //               icon: Icon(authController.passVisibility.value
      //                   ? Icons.visibility
      //                   : Icons.visibility_off),
      //             ),
      //             title: "Password",
      //            ),
      //           ),
      //           Align(
      //             alignment: Alignment.centerRight,
      //             child: InkWell(
      //               onTap: () => Get.toNamed(Routes.forgotPasswordPage),
      //               child: CustomText(
      //                 text: 'Forgot Password?',
      //                 fontSize: 13,
      //                 fontWeight: FontWeight.w500,
      //                 color: CustomColors.textColor9,
      //               ),
      //             ),
      //           ),
      //           Padding(
      //             padding: const EdgeInsets.symmetric(vertical: 20),
      //             child: CustomButton(
      //               title: 'Login',
      //               onTap: () {
      //                 if(formKey.currentState!.validate()){
      //                   // authController.login();
      //                 }
      //               },
      //             ),
      //           ),
      //           LinkAuthWidget(
      //             title: "Don't have an account?  ",
      //             text: 'Register',
      //             onTap: () => Get.toNamed(Routes.registerPage),
      //           ),
      //         ],
      //       ),
      //     ),
      // ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            AuthTopWidget(),
            LoginSignUp(),
            SizedBox(height: 20.0,),
            TextAndTextFiledWidget(
              controller: authController.phoneNumberController,
              title: 'ENTER MOBILE NUMBER',
              hint: '+91 1234567890',
            ),
            CustomText(text: 'We will send you an OTP on this mobile number'),
            CustomButton(
                title: 'CONTINUE',
                size: Size(80, 50),
                onTap: (){}
            ),
            LinkAuthWidget()
          ],
        ),
      ),
    );
  }
}
