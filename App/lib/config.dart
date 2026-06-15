class Config {
  static const String appName = "Doctor Patient App";
  static const String androidApiURL = "10.0.2.2:3000";
  static const String iOSApiURL = "127.0.0.1:3000";
  static const String loginURLPath = "/api/auth/login";

  static const String signUpURLPath = "/api/auth/signUp";
  static const String logOutURLPath = "/api/auth/logout";

  static const String userProfileURLPath =
      "/api/user/getUser"; // query parameter as ?username="TestUser"
  static const String userListURLPath = "/api/user/getUserList";
  static const String doctorListURLPath = "/api/doctor/getDoctorList";
  static const String updateUserWithProfilePhoto =
      "/api/user/updateUserWithProfilePhoto";

  static const String patientListURLPath = "/api/doctor/getPatientList";

  static const String messageListURLPath = "/api/message/getMessageList";
  static const String messageListWithReceiverIdURLPath =
      "/api/message/getMessageListWithReceiverId";
  static const String messageListWithSenderIdURLPath =
      "/api/message/getMessageListWithSenderId";
  static const String messageListWithSenderAndReceiverIdURLPath =
      "/api/message/getMessageListWithSenderAndReceiverId";

  static const String messageList = "/api/message/getMessageListWithReceiverId";

  static const String sendMessageToUser = "/api/message/sendMessageToUser";
}
