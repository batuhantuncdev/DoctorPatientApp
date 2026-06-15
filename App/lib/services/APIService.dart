import 'dart:convert';

import 'package:doctorpatientapp/models/DoctorResponseModel.dart';
import 'package:doctorpatientapp/models/LogOutRequestModel.dart';
import 'package:doctorpatientapp/models/LogOutResponseModel.dart';
import 'package:doctorpatientapp/models/LoginRequestModel.dart';
import 'package:doctorpatientapp/models/LoginResponseModel.dart';
import 'package:doctorpatientapp/models/MessageListResponseModel.dart';
import 'package:doctorpatientapp/models/SendMessageRequestModel.dart';
import 'package:doctorpatientapp/models/SendMessageResponseModel.dart';
import 'package:doctorpatientapp/models/SignUpRequestModel.dart';
import 'package:doctorpatientapp/models/SignUpResponseModel.dart';
import 'package:http/http.dart' as http;
import '../config.dart';
import 'SharedService.dart';
import 'dart:io' show File, Platform;

class APIService {
  static var client = http.Client();
  static var url;

  static Future<LoginResponseModel> login(
      LoginRequestModel loginRequestModel) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL, Config.loginURLPath);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.loginURLPath);
    }

    var response = await client.post(
      url,
      headers: requestHeaders,
      body: jsonEncode(loginRequestModel.toJson()),
    );

    // SHARED
    if (response.statusCode == 200) {
      await SharedService.setLoginDetails(loginResponseModel(response.body));
      return loginResponseModel(response.body);
    } else {
      return LoginResponseModel(
          message: "Hata Olustu", token: null, user: null);
    }
  }

  static Future<SignUpResponseModel> signUp(
      SignUpRequestModel signUpRequestModel) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL, Config.signUpURLPath);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.signUpURLPath);
    }

    var response = await client.post(
      url,
      headers: requestHeaders,
      body: jsonEncode(signUpRequestModel.toJson()),
    );

    return signUpResponseModel(response.body);
  }

  static Future<LogOutResponseModel> logOut(
      LogOutRequestModel logOutRequestModel) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL, Config.logOutURLPath);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.logOutURLPath);
    }

    var response = await client.post(
      url,
      headers: requestHeaders,
      body: jsonEncode(logOutRequestModel.toJson()),
    );
    print("STATUS CODE: ");
    print(response.statusCode);
    if (response.statusCode == 200) {
      return logOutResponseModel(response.body);
    } else {
      return LogOutResponseModel(message: "Hata Olustu", user: null);
    }
  }

  static Future<DoctorResponseModel> getDoctorList() async {
    var loginDetails = await SharedService.loginDetails();

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL, Config.doctorListURLPath);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.doctorListURLPath);
    }

    var response = await client.get(url, headers: requestHeaders);

    return doctorResponseModel(response.body);
  }

  static Future<DoctorResponseModel> getPatientList() async {
    var loginDetails = await SharedService.loginDetails();

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL, Config.patientListURLPath);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.patientListURLPath);
    }

    var response = await client.get(url, headers: requestHeaders);

    return doctorResponseModel(response.body);
  }

  static Future<MessageListResponseModel> getMessageListWithReceiverId(
      String receiverId) async {
    var loginDetails = await SharedService.loginDetails();

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    final queryParameters = {
      'receiverId': receiverId,
    };
    print('receiverId: ' + receiverId);
    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL,
          Config.messageListWithReceiverIdURLPath, queryParameters);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.messageListWithReceiverIdURLPath,
          queryParameters);
    }

    var response = await client.get(url, headers: requestHeaders);

    return messageListResponseModel(response.body);
  }

  static Future<MessageListResponseModel> getMessageListWithSenderId(
      String senderId) async {
    var loginDetails = await SharedService.loginDetails();

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    final queryParameters = {
      'senderId': senderId,
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL,
          Config.messageListWithSenderIdURLPath, queryParameters);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.messageListWithSenderIdURLPath,
          queryParameters);
    }

    var response = await client.get(url, headers: requestHeaders);

    return messageListResponseModel(response.body);
  }

  static Future<MessageListResponseModel> getMessageList() async {
    var loginDetails = await SharedService.loginDetails();

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    if (Platform.isAndroid) {
      url =
          Uri.http(Config.androidApiURL, Config.messageListWithSenderIdURLPath);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.messageListURLPath);
    }

    var response = await client.get(url, headers: requestHeaders);

    return messageListResponseModel(response.body);
  }

  static Future<MessageListResponseModel> getMessageListWithReceiverAndSenderId(
      String receiverId, String senderId) async {
    var loginDetails = await SharedService.loginDetails();

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    final queryParameters = {
      'receiverId': receiverId,
      'senderId': senderId,
    };
    print('receiverId: ' + receiverId);
    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL,
          Config.messageListWithSenderAndReceiverIdURLPath, queryParameters);
    } else {
      url = Uri.http(Config.iOSApiURL,
          Config.messageListWithSenderAndReceiverIdURLPath, queryParameters);
    }

    var response = await client.get(url, headers: requestHeaders);

    return messageListResponseModel(response.body);
  }

  static Future<SendMessageResponseModel> sendMessageToUser(
      SendMessageRequestModel sendMessageRequestModel) async {
    var loginDetails = await SharedService.loginDetails();

    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL, Config.sendMessageToUser);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.sendMessageToUser);
    }

    print(sendMessageRequestModel.toJson());

    var response = await client.post(
      url,
      headers: requestHeaders,
      body: jsonEncode(sendMessageRequestModel.toJson()),
    );

    print(response.statusCode);
    print(response.body);
    return sendMessageResponseModel(response.body);
  }

  static Future<String> getProfileImage(String userId) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'multipart/form-data',
    };
    if (Platform.isAndroid) {
      url = Uri.http(
          Config.androidApiURL, "uploads/" + userId + "-profileImage.png");
    } else {
      url =
          Uri.http(Config.iOSApiURL, "uploads/" + userId + "-profileImage.png");
    }

    var response = await client.get(url, headers: requestHeaders);

    return response.body;
  }

  static uploadProfileImage(String userId, String filePath) async {
    var loginDetails = await SharedService.loginDetails();
    print('USERID: ' + userId);
    print('FILEPATH: ' + filePath);

    Map<String, String> requestHeaders = {
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${loginDetails!.token}',
    };

    if (Platform.isAndroid) {
      url = Uri.http(Config.androidApiURL, Config.updateUserWithProfilePhoto);
    } else {
      url = Uri.http(Config.iOSApiURL, Config.updateUserWithProfilePhoto);
    }

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll(requestHeaders);
    request.files.add(await http.MultipartFile.fromPath(
        "profileImage", filePath,
        filename: userId + "-profileImage.png"));

    var response = await request.send();
    var responsed = await http.Response.fromStream(response);

    final responseData = json.decode(responsed.body);

    print("STATUS CODE: ");
    print(responseData);
    print(response.statusCode);
    if (response.statusCode == 200) {
      print("SUCCESS");
      print(responseData);
    } else {
      print("ERROR");
    }
  }
}
