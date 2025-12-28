
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:media_mall/services/http_service.dart';
import 'package:media_mall/constants/constants.dart';
import 'package:media_mall/route/routes.dart';
import 'package:media_mall/utils/app_urls.dart';
import 'package:media_mall/utils/hive_store_util.dart';
import 'package:media_mall/utils/utils.dart';

class AuthController extends GetxController {
  // HttpService httpService = HttpService();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  RxBool passVisibility = true.obs;
  RxBool passVisibility2 = true.obs;
  TextEditingController passwordController2 = TextEditingController();
  TextEditingController confirmPasswordController2 = TextEditingController();
  Color selectColor = Colors.grey;
  // PhoneNumber phoneNumber = PhoneNumber(phoneNumber: '',isoCode: 'AU');

  // register() async {
  //     var response = await httpService.postRequest(AppUrls.registerUrl,showLoading: true,closeLoading: true,rowData: {
  //       "first_name": firstNameController.text.trim(),
  //       "last_name": lastNameController.text.trim(),
  //       "email": emailController.text.trim(),
  //       "password": passwordController.text.trim(),
  //       // "country_code": phoneNumber.isoCode,
  //       "phone_number": phoneNumberController.text.trim(),
  //       "role": "user"
  //     });
  //
  //     if(checkResponse(response.statusCode)){
  //       HiveStoreUtil.setString(HiveStoreUtil.accessTokenKey, response.data['data']?['token'] ?? "");
  //       HiveStoreUtil.setString(HiveStoreUtil.userIdKey, response.data['data']?['user']?['_id'] ?? "");
  //       HiveStoreUtil.setString(HiveStoreUtil.firstNameKey, response.data['data']?['user']?['first_name'] ?? "");
  //       HiveStoreUtil.setString(HiveStoreUtil.lastNameKey, response.data['data']?['user']?['last_name'] ?? "");
  //       HiveStoreUtil.setString(HiveStoreUtil.emailKey, response.data['data']?['user']?['email'] ?? "");
  //       HiveStoreUtil.setBool(HiveStoreUtil.showProfileKey, true);
  //       Get.offAllNamed(Routes.profilePage);
  //     }
  // }
  //
  // login() async {
  //   var response = await httpService.postRequest(AppUrls.loginUrl,useAuthorization: false,showLoading: true,closeLoading: true,rowData: {
  //     "email" : emailController.text.trim(),
  //     "password" : passwordController.text.trim()
  //   });
  //   if(checkResponse(response.statusCode)){
  //     HiveStoreUtil.setString(HiveStoreUtil.accessTokenKey, response.data['data']?['token'] ?? "");
  //     HiveStoreUtil.setString(HiveStoreUtil.userIdKey, response.data['data']?['user']?['_id'] ?? "");
  //     HiveStoreUtil.setString(HiveStoreUtil.firstNameKey, response.data['data']?['user']?['first_name'] ?? "");
  //     HiveStoreUtil.setString(HiveStoreUtil.lastNameKey, response.data['data']?['user']?['last_name'] ?? "");
  //     HiveStoreUtil.setString(HiveStoreUtil.emailKey, response.data['data']?['user']?['email'] ?? "");
  //     HiveStoreUtil.setString(HiveStoreUtil.phoneNumberKey, response.data['data']?['user']?['phone_number'] ?? "");
  //     Get.offAllNamed(Routes.homePage);
  //   }
  // }
  //
  // forgotPassword() async {
  //   var response = await httpService.postRequest(AppUrls.forgotPasswordUrl,useAuthorization: false,showLoading: true,closeLoading: true, rowData: {
  //     "email": emailController.text.trim()
  //   });
  //   if(checkResponse(response.statusCode)){
  //     Utils.showToast("OTP sent to this mail.");
  //     Get.toNamed(Routes.verifyCodePage);
  //   }
  // }
  //
  // verifyOTP(otp) async {
  //   var response = await httpService.postRequest(AppUrls.verifyOtpUrl,useAuthorization: false,showLoading: true,closeLoading: true, rowData: {
  //     "otp":otp,
  //     "email": emailController.text.trim()
  //   });
  //   if(checkResponse(response.statusCode)){
  //     Utils.showToast("OTP verified successfully!");
  //     Get.offNamed(Routes.createNewPasswordPage);
  //     HiveStoreUtil.setString(HiveStoreUtil.accessTokenKey, response.data['token'] ?? "");
  //   }
  // }
  //
  // changePassword() async {
  //   var response = await httpService.putRequest(AppUrls.changePasswordUrl,showLoading: true,closeLoading: true, rowData: {
  //     "password": confirmPasswordController2.text.trim()
  //   });
  //   if(checkResponse(response.statusCode)){
  //     Utils.showToast("Password updated successfully! Please Login");
  //     Get.offAllNamed(Routes.loginPage);
  //   }
  //   update();
  // }
  //
  // deleteAccount() async {
  //   var response = await httpService.deleteRequest(AppUrls.deleteUserUrl,showLoading: true,closeLoading: true, rowData: {});
  //   if(checkResponse(response.statusCode)){
  //     HiveStoreUtil.clear();
  //     Utils.showToast(response.data['message']);
  //     Get.offAllNamed(Routes.loginPage);
  //   }
  //   update();
  // }
  //
  // removeFcmToken()async{
  //   if(HiveStoreUtil.getString(HiveStoreUtil.fcmTokenKey).isNotEmpty){
  //     try{
  //       await httpService.postRequest(AppUrls.removeFcmTokenUrl,rowData: {
  //         "fcm_token" : fcmToken
  //       });
  //     } catch (e) {}
  //   }
  //
  //   HiveStoreUtil.clear();
  //   Get.offAllNamed(Routes.loginPage);
  // }
}