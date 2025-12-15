// ignore_for_file: constant_identifier_names

const String url = "https://palegoldenrod-stinkbug-923492.hostingersite.com";
//const String url = "http://172.16.200.11:8000";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class Endpoints {
  Endpoints._();

  static String logIn() => "/api/user-login";
  static String signUp() => "/api/user-signup";
  //user-logout
  static String logout() => "/api/user-logout";
  static String user() => "/api/user-profile-name";
  //send-otp, verify-otp , reset-password
  static String forgotPassword() => "/api/send-otp";
  static String verifyOtp() => "/api/verify-otp";
  static String resetPassword() => "/api/reset-password";
  //all_notification
  static String notification() => "/api/all_notification";

  ///trip/store
  static String tripStore() => "/api/trip/store";

  ///trip/list
  static String tripList() => "/api/trip";

  ///trip/update
  static String tripUpdate(String id) => "/api/trip/update";

  ///trip/delete
  static String tripDelete(String id) => "/api/trip/delete";
  //get-all-daylifters
  static String getAllDayLifters() => "/api/get-all-daylifters";
  //trip-purpose
  static String tripPurpose() => "/api/trip-purpose";
  static String shareUserMood() => "/api/share-user-mood";
  static String taskCategories() => "/api/category-fetch";
  static String tripArchive() => "/api/trip-archive";
  static String allTripArchive() => "/api/get-trip-archive";
  static String addTrip() => "/api/trip/store";
  static String allTrip() => "/api/trip";
  static String profileInfo() => "/api/user-profile-name";
  static String updateTrip() => "/api/trip/update";
  static String deleteTrip() => "/api/trip/delete";
  static String deleteImage() => "/api/trip-archive-image_delete";
  static String updateArchive() => "/api/trip-archive-update";
  static String archiveMemory() => "/api/trip/memory";
  static String userMoods() => "/api/get-user-moods";
  static String profileUpdate() => "/api/user-profile";
  static String deleteAccount() => "/api/user-delete";
  static String addTask() => "/api/task-store";
  static String getTask() => "/api/get-task";
  static String deleteTask() => "/api/task-delete";
  static String storeReminder() => "/api/store-reminder";
  static String storeFcm() => "/api/store-user-fcm-token";
  static String fetchReminder() => "/api/fetch-reminder";
  static String updateDailyToggle() => "/api/update-daily-toggle";
  static String deleteMood() => "/api/delete-user-mood";
  static String updateTaskStatus() => "/api/task-update-status";
  //shop-categories
  // static String getShopByCategories(String slug) =>
  //     "/api/shop-categories/$slug/";

  static String example() => "/api/";
}
