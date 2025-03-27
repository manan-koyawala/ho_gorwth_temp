import 'package:shared_preferences/shared_preferences.dart';

class CommonSharedPreferences {
  static late SharedPreferences prefs;

  static String introValue = "intro_value";
  static String userTokenKey = "get_user_token";
  static String userTempTokenKey = "temp_user_token";

  // * user profile data
  static String userNameKey = "userName";
  static String userEmailKey = "userEmail";
  static String userTempEmailKey = "userTempEmail";
  static String userMobileNumberKey = "userMobileNumber";
  static String userGenderKey = "userGender";
  static String userDobKey = "userDob";
  static String userAddressKey = "userAddress";
  static String mobileVerified = "mobileVerified";
  static String emailVerified = "emailVerified";
  static String imageUrl = "image_url_key";
  static String imageName = "image_name_key";
  static String showMyLearning = "show_mylearning_key";

  static Future<void> preference() async {
    prefs = await SharedPreferences.getInstance();
  }

  // * to set intro screen
  static setIntro(bool introBool) async {
    return await prefs.setBool(introValue, introBool);
  }

  static getIntro() {
    return prefs.getBool(introValue) ?? false;
  }

  // * user token
  static setUserToken(String userToken) async {
    return await prefs.setString(userTokenKey, userToken);
  }

  static String getUserToken() {
    return prefs.getString(userTokenKey) ?? "";
  }

  // * user temp token
  static setUserTempToken(String userTempToken) async {
    return await prefs.setString(userTempTokenKey, userTempToken);
  }

  static String getUserTempToken() {
    return prefs.getString(userTempTokenKey) ?? "";
  }

  // * set user profile data
  static setUserName(String userName) async {
    return await prefs.setString(userNameKey, userName);
  }

  static String getUserName() {
    return prefs.getString(userNameKey) ?? "";
  }

  static setUserEmail(String userEmail) async {
    return await prefs.setString(userEmailKey, userEmail);
  }

  static String getUserEmail() {
    return prefs.getString(userEmailKey) ?? "";
  }

  static setUserMobileNumber(String userMobileNumber) async {
    return await prefs.setString(userMobileNumberKey, userMobileNumber);
  }

  static String getUserMobileNumber() {
    return prefs.getString(userMobileNumberKey) ?? "";
  }

  static setUserGender(String userGender) async {
    return await prefs.setString(userGenderKey, userGender);
  }

  static String getUserGender() {
    return prefs.getString(userGenderKey) ?? "";
  }

  static setUserDOB(String userDOB) async {
    return await prefs.setString(userDobKey, userDOB);
  }

  static String getUserDOB() {
    return prefs.getString(userDobKey) ?? "";
  }

  static setUserAddress(String userAddress) async {
    return await prefs.setString(userAddressKey, userAddress);
  }

  static String getUserAddress() {
    return prefs.getString(userAddressKey) ?? "";
  }

  static setMobileVerified(bool isVerifiedNumber) async {
    return await prefs.setBool(mobileVerified, isVerifiedNumber);
  }

  static bool getMobileVerified() {
    return prefs.getBool(mobileVerified) ?? false;
  }

  static setEmailVerified(bool isVerifiedEmail) async {
    return await prefs.setBool(emailVerified, isVerifiedEmail);
  }

  static bool getEmailVerified() {
    return prefs.getBool(emailVerified) ?? false;
  }

  static setProfileImgUrl(String profileImgUrl) async {
    return await prefs.setString(imageUrl, profileImgUrl);
  }

  static String getProfileImgUrl() {
    return prefs.getString(imageUrl) ?? "";
  }

  static setProfileImgName(String imageName1) async {
    return await prefs.setString(imageName, imageName1);
  }

  static String getProfileImgName() {
    return prefs.getString(imageName) ?? "";
  }

  // * clear pref data
  static Future<void> clearAllPref() async {
    prefs.clear();
    CommonSharedPreferences.setIntro(true);
  }

  // * to show my learning screen
  static setShowMyLearning(bool showMyLearningBool) async {
    return await prefs.setBool(showMyLearning, showMyLearningBool);
  }

  static getShowMyLearning() {
    return prefs.getBool(showMyLearning) ?? false;
  }

  static setTemToken(String temToken) {}

  static void setAccessToken(String accessToken) {}

  static getToken() {}

  static void clearUserData() {}

  static getAuthToken() {}
}
