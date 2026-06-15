import 'package:doctorpatientapp/constants/ColorConstants.dart';
import 'package:doctorpatientapp/models/MessageListResponseModel.dart';
import 'package:doctorpatientapp/models/SendMessageRequestModel.dart';
import 'package:doctorpatientapp/services/APIService.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

class ChatDetailPage extends StatefulWidget {
  final String receiverUserName;
  final String receiverUserId;
  final int isReceiverOnline;

  const ChatDetailPage(
      {Key? key,
      required this.receiverUserName,
      required this.receiverUserId,
      required this.isReceiverOnline})
      : super(key: key);

  @override
  _ChatDetailPageState createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  late Future<MessageListResponseModel> messageListResponse;
  final LocalStorage storage = LocalStorage('localstorage_app');
  late FirebaseMessaging messaging;

  @override
  void initState() {
    super.initState();
    messaging = FirebaseMessaging.instance;
    // messaging.subscribeToTopic("doctorPatient");
    // messaging.unsubscribeFromTopic("messaging");

    messageListResponse =
        // hem receiver hem sender gonder liste halinde gelsin
        APIService.getMessageListWithReceiverAndSenderId(
            widget.receiverUserId, storage.getItem("userId"));
  }

  @override
  Widget build(BuildContext context) {
    messaging.getToken().then((value) {
      print(value);
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      print("message recieved");
      print(event.notification!.body);
      print(event.notification!.title);
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (BuildContext context) => super.widget));
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('Message clicked!');
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (BuildContext context) => super.widget));
    });

    final messageTextFieldController = TextEditingController();
    String username = storage.getItem('username');
    String usertype = storage.getItem('usertype');
    int isOnline = storage.getItem('isOnline');
    String userId = storage.getItem("userId");
    bool isReceiverOnlineBool;
    String messageType;
    DateTime today = new DateTime.now();
    String dateSlug =
        "${today.year.toString()}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

    if (widget.isReceiverOnline == 1) {
      isReceiverOnlineBool = true;
    } else {
      isReceiverOnlineBool = false;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: ColorConstants.customLightColor,
        flexibleSpace: SafeArea(
          child: Container(
            padding: EdgeInsets.only(right: 16),
            child: Row(
              children: <Widget>[
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        widget.receiverUserName,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: 6,
                      ),
                      Text(
                        isReceiverOnlineBool ? "Online" : "Offline",
                        style: TextStyle(
                            color: isReceiverOnlineBool
                                ? Colors.green
                                : Colors.red,
                            fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: <Widget>[
          FutureBuilder<MessageListResponseModel>(
            future: messageListResponse,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return SizedBox(
                  width: double.maxFinite,
                  height: MediaQuery.of(context).size.height / 1.3,
                  child: SingleChildScrollView(
                    physics: ScrollPhysics(),
                    child: Column(
                      children: <Widget>[
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: snapshot.data!.result.length,
                          itemBuilder: (BuildContext context, int index) {
                            if (snapshot
                                    .data!.result[index].messageReceiverId ==
                                widget.receiverUserId) {
                              messageType = "sender";
                            } else if (snapshot
                                    .data!.result[index].messageSenderId ==
                                widget.receiverUserId) {
                              messageType = "receiver";
                            } else {
                              messageType = "";
                            }
                            return Container(
                              padding: EdgeInsets.only(
                                  left: 14, right: 14, top: 10, bottom: 10),
                              child: Align(
                                alignment: (messageType == "receiver"
                                    ? Alignment.topLeft
                                    : Alignment.topRight),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: (messageType == "receiver"
                                        ? Colors.grey.shade200
                                        : Colors.blue[200]),
                                  ),
                                  padding: EdgeInsets.all(16),
                                  child: Text(
                                    snapshot.data!.result[index].message,
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              } else if (snapshot.hasError) {
                return Text('${snapshot.error}');
              }
              return const CircularProgressIndicator();
            },
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
              height: 60,
              width: double.infinity,
              color: Colors.white,
              child: Row(
                children: <Widget>[
                  GestureDetector(
                    onTap: () {
                      print("UPLOAD FILE");
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: Colors.lightBlue,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    child: TextField(
                      controller: messageTextFieldController,
                      decoration: InputDecoration(
                          hintText: "Mesaj Gonder",
                          hintStyle: TextStyle(color: Colors.black54),
                          border: InputBorder.none),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  FloatingActionButton(
                    onPressed: () {
                      APIService.sendMessageToUser(SendMessageRequestModel(
                          messageSenderId: userId,
                          messageReceiverId: widget.receiverUserId,
                          message: messageTextFieldController.text,
                          messageTime: dateSlug,
                          messageNotificationEventName: "testEvent",
                          isDelivered: 0,
                          messageSenderUsername: username,
                          messageReceiverUsername: widget.receiverUserName));
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (BuildContext context) => super.widget));
                    },
                    child: Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 18,
                    ),
                    backgroundColor: Colors.blue,
                    elevation: 0,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
