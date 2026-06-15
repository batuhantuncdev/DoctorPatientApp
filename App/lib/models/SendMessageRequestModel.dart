class SendMessageRequestModel {
  SendMessageRequestModel({
    required this.messageSenderId,
    required this.messageReceiverId,
    required this.message,
    required this.messageTime,
    required this.messageNotificationEventName,
    required this.isDelivered,
    required this.messageSenderUsername,
    required this.messageReceiverUsername,
  });
  late final String messageSenderId;
  late final String messageReceiverId;
  late final String message;
  late final String messageTime;
  late final String messageNotificationEventName;
  late final int isDelivered;
  late final String messageSenderUsername;
  late final String messageReceiverUsername;

  SendMessageRequestModel.fromJson(Map<String, dynamic> json) {
    messageSenderId = json['messageSenderId'];
    messageReceiverId = json['messageReceiverId'];
    message = json['message'];
    messageTime = json['messageTime'];
    messageNotificationEventName = json['messageNotificationEventName'];
    isDelivered = json['isDelivered'];
    messageSenderUsername = json['messageSenderUsername'];
    messageReceiverUsername = json['messageReceiverUsername'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['messageSenderId'] = messageSenderId;
    _data['messageReceiverId'] = messageReceiverId;
    _data['message'] = message;
    _data['messageTime'] = messageTime;
    _data['messageNotificationEventName'] = messageNotificationEventName;
    _data['isDelivered'] = isDelivered;
    _data['messageSenderUsername'] = messageSenderUsername;
    _data['messageReceiverUsername'] = messageReceiverUsername;
    return _data;
  }
}
