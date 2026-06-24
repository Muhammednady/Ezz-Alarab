class AppLinks {
  // ignore: unused_field
  //static const String testUrl = 'https://ezz-elarab.mindset-training.tech/api';
  static const String testUrl = "https://ezzalarabs.com/api";
  static const String logIn = "$testUrl/login";
  static const String signUp = "$testUrl/register";
  static const String sentOtp = "$testUrl/send-otp";
  static const String verifyOtp = "$testUrl/verify-otp";
  static const String resetPassword = "$testUrl/set-password";
  static const String changePassword = "$testUrl/change-password";

  static const String logout = "$testUrl/logout";
  static const String categories = "$testUrl/categories";

  //Favorites
  static const String favorites = "$testUrl/favorites";

  //Classifications
  static const String classifications = "$testUrl/classifications";

  static const String jobs = "$testUrl/jobs";
  static const String applyJob = "$testUrl/jobs/apply";

  static String jobDetails(int jobId) => "$testUrl/jobs/$jobId";

  //social authentication
  static const String socialLogin = "$testUrl/auth/social-login";

  static const String services = "$testUrl/vendors";
  static const String vendor = "$testUrl/vendor";

  static const String serviceItem = "$testUrl/vendors/show";

  static const String profile = "$testUrl/profile";
  static const String states = "$testUrl/states";

  static const String list_own_business = "";

  static const String appliedJobs = "$testUrl/applied-jobs";
  //static const String reviews = "$testUrl/vendors/13/reviews";
  static String createReviewLink(String id) => "$testUrl/vendors/$id/reviews";

  // static String switchBusiness(String id) => "$testUrl/vendor/$id/switch";

  //static const String submitBusiness = "$testUrl/add_business";
  static const String addBusinessStepOne = "$testUrl/vendor/register/step-one";
  static const String addBusinessStepTwo = "$testUrl/vendor/register/step-two";
  static const String addBusinessFinalStep = "$testUrl/vendor/register";

  static const String languages = "$testUrl/languages";

  static const String vendorBusiness = "$testUrl/vendor/accounts";
  //banners
  static const String banners = "$testUrl/banners";

  static const String deleteAccount = "$testUrl/account";

  //job
  static const String addJob = "$testUrl/vendor/jobs";

  static const String getVendorJobs = "$testUrl/vendor/jobs";
  static const String vendorAcceptApplication =
      '${testUrl}/vendor/job/applicants';

  //business
  static const String getBusinessAccounts = "$testUrl/vendor/accounts";
  static String switchBusiness(int businessId) =>
      "$testUrl/vendor/$businessId/switch";
  static const String switchToUser = "$testUrl/user/switch";
  static const String vendorInsights = "$testUrl/vendor/insights";

  static const String getVendorProfile = "$testUrl/vendor/profile";
  static const String updateVendorProfile = "$testUrl/vendor/profile";

  //changeLanguage
  static const String changeLangugae = "$testUrl/change-language";
}
