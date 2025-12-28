import '../constants/constants.dart';


///  this class contains App Urls.
///  it helps to centralize all the urls.
///
class AppUrls {
  static String base_url = InDevelopment ? 'https://packsend-backend.vercel.app' : "https://pack-api.equitusadvisory.com.au";
  static String auth_base_url = "${base_url}/auth/";
  static String user_base_url = "${base_url}/user/";
  static String api_base_url = "${base_url}/api";

  static String registerUrl = "${base_url}/register";
  static String loginUrl = "${base_url}/login";
  static String verifyOtpUrl = "${base_url}/verify-otp";
  static String forgotPasswordUrl = "${base_url}/forgot-password";
  static String changePasswordUrl = "${base_url}/change-password";
  static String createPickupUrl = "${base_url}/customer/create-pickup";
  static String createDropoffUrl = "${base_url}/customer/create-dropof";
  static String updateProfileUrl = "${base_url}/customer/update-profile";
  static String getProfileUrl = "${base_url}/customer/get-profile";
  static String addPackageUrl = "${base_url}/customer/add-package";
  static String addOtherDetailsUrl = "${base_url}/customer/add-other-details";
  static String requestUrgentUrl = "${base_url}/customer/parcel-urgent-request";
  static String parcelListUrl = "${base_url}/customer/parcel-list";
  static String parcelCancelUrl = "${base_url}/customer/parcel-cancel";
  static String placesUrl(address) => "${base_url}/places?address=$address";
  static String placeDetailsUrl(placeid) => "${base_url}/place-details?placeid=$placeid";
  static String addressUrl = "${base_url}/customer/get-address";
  static String addAddressUrl = "${base_url}/customer/create-address";
  static String updateAddressUrl = "${base_url}/customer/update-address";
  static String deleteAddressUrl = "${base_url}/customer/delete-address";
  static String deleteParcelUrl = "${base_url}/customer/parcel-delete";
  static String createEventUrl = "${base_url}/customer/create-event";
  static String getEventUrl = "${base_url}/customer/get-event";
  static String updateEventUrl = "${base_url}/customer/update-event";
  static String deleteEventUrl = "${base_url}/customer/delete-event";
  static String getByIdEventUrl = "${base_url}/customer/event-by-id";
  static String contactUSUrl = "${base_url}/customer/contact-us";
  static String updatePasswordUrl = "${base_url}/customer/update-current-password";
  static String deleteUserUrl = "${base_url}/customer/delete-user";
  static String otherServiceUrl = "${base_url}/customer/add-other-details";
  static String addDocumentUrl = "${base_url}/customer/add-document-details";
  static String uploadSourceUrl = "${base_url}/upload-source";
  static String getDetailsUrl = "${base_url}/customer/parcel-details";
  static String addParcelUrl = "${base_url}/customer/add-parcel-contents";
  static String attachmentUrl(page) => '${base_url}/customer/attachment-list?page=$page&limit=$PageSize';
  static String attachmentCountUrl = "${base_url}/customer/get-attachment-count";
  static String updateAttachmentUrl = "${base_url}/customer/update-attachment";
  static String updateParcelUrl = "${base_url}/customer/upload-parcel";
  static String saveFcmTokenUrl = "${base_url}/customer/save-fcm-token";
  static String removeFcmTokenUrl = "${base_url}/customer/remove-fcm-token";
  static String createOrderUrl = "${base_url}/customer/create-order";
  static String bulkUrl = "${base_url}/customer/data-sheet";

}