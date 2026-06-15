import 'User.dart';
import 'dart:convert';

MessageListResponseModel messageListResponseModel(String str) =>
    MessageListResponseModel.fromJson(json.decode(str));

class MessageListResponseModel {
  MessageListResponseModel({
    required this.message,
    required this.result,
  });
  late final String message;
  late final List<Result> result;

  MessageListResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    result = List.from(json['result']).map((e) => Result.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['message'] = message;
    _data['result'] = result.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Result {
  Result({
    required this.id,
    required this.messageSenderId,
    required this.messageReceiverId,
    required this.message,
    required this.messageTime,
    this.messageNotificationEventName,
    required this.isDelivered,
    required this.messageSenderUsername,
    required this.messageReceiverUserName,
  });
  late final String id;
  late final String messageSenderId;
  late final String messageReceiverId;
  late final String message;
  late final String messageTime;
  late final String? messageNotificationEventName;
  late final int isDelivered;
  late final String messageSenderUsername;
  late final String messageReceiverUserName;

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    messageSenderId = json['messageSenderId'];
    messageReceiverId = json['messageReceiverId'];
    message = json['message'];
    messageTime = json['messageTime'];
    messageNotificationEventName = null;
    isDelivered = json['isDelivered'];
    messageSenderUsername = json['messageSenderUsername'];
    messageReceiverUserName = json['messageReceiverUserName'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['messageSenderId'] = messageSenderId;
    _data['messageReceiverId'] = messageReceiverId;
    _data['message'] = message;
    _data['messageTime'] = messageTime;
    _data['messageNotificationEventName'] = messageNotificationEventName;
    _data['isDelivered'] = isDelivered;
    _data['messageSenderUsername'] = messageSenderUsername;
    _data['messageReceiverUserName'] = messageReceiverUserName;
    return _data;
  }
}
