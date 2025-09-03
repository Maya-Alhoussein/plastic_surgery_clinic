///local
// const String baseUrl="http://192.168.0.54:8000/api";
///online
// const String baseUrl="https://pal-i.com/api";
const String baseUrl = "https://dms.kodiee.online/api/new-back";

class Urls {
  static const String signUpPatients = "$baseUrl/patients/register";
  static const String logout = "$baseUrl/logout";
  static const String login = "$baseUrl/login";
  static const String linksByStatus = "$baseUrl/links/my/:link_status";
  static const String checkLink = "$baseUrl/check/:linkType";
  static const String linkResult = "$baseUrl/link/:link_id/results";
  static const String profile = "$baseUrl/profile";
  static const String getPosts = "$baseUrl/posts";
  static const String createConsulting = "$baseUrl/posts";
  static const String getMyPosts = "$baseUrl/posts/my-consultings";
  static const String getSettings = "$baseUrl/settings";
  static const String sendCode = "$baseUrl/forget-password/send-code";
  static const String checkCode = "$baseUrl/forget-password/code-check";
  static const String resetPassword = "$baseUrl/forget-password/reset-password";
  static const String getAvailableTime =
      "$baseUrl/reservations/available-times";
  static const String getTreatments = "$baseUrl/treatments";
  static const String createReservation = "$baseUrl/reservations";
  static const String getReservation = "$baseUrl/reservations";
  static String getReservationDetails(int id) => "$baseUrl/reservations/$id";
  static const String getSlider = "$baseUrl/sliders";
  static const String getNotification = "$baseUrl/notifications";

  static String markNotificationRead = "$baseUrl/notifications";
  static const String getNotificationCount =
      "$baseUrl/notifications/count-unread";
  static const String getProfile = "$baseUrl/my-profile";
  static const String addStory = "$baseUrl/stories";
  static const String getStories = "$baseUrl/stories";
  static const String recommendations = "$baseUrl/recommendations";
  static const String getGoals = "$baseUrl/goals";

  static String addLike(int id) => "$baseUrl/posts/add-reaction/$id";

  static String getReportMedia(int id) => "$baseUrl/reservations/get-media/$id";

  static String getPays(int id) => "$baseUrl/reservations/$id/pays";

  static String storePay(int id) => "$baseUrl/transactions/$id";

  static String resendCode(int id) => "$baseUrl/transactions/resend-code/$id";

  static String confirmPay(int id) =>
      "$baseUrl/transactions/complete-transaction/$id";

  static String deletePay(int id) => '$baseUrl/reservations/pays/$id';
  static String getBudget = '$baseUrl/transactions/my-transactions';
  static String getAiImage = '$baseUrl/image-predict';
  static String getQuestions = '$baseUrl/questions';
}
