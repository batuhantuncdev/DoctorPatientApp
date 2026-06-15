import 'dart:io';

import 'package:doctorpatientapp/constants/ColorConstants.dart';
import 'package:doctorpatientapp/models/LogOutRequestModel.dart';
import 'package:doctorpatientapp/models/MessageListResponseModel.dart';
import 'package:doctorpatientapp/services/APIService.dart';
import 'package:doctorpatientapp/utils/UserData.dart';
import 'package:doctorpatientapp/widgets/ProfileWidget.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:localstorage/localstorage.dart';

import 'ChatDetailPage.dart';

class DoctorHomePage extends StatefulWidget {
  const DoctorHomePage({Key? key}) : super(key: key);

  @override
  _DoctorHomePageState createState() => _DoctorHomePageState();
}

class _DoctorHomePageState extends State<DoctorHomePage>
    with TickerProviderStateMixin {
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  final staticImagePath = UserData.imagePath;

  @override
  Widget build(BuildContext context) {
    final LocalStorage storage = LocalStorage('localstorage_app');
    TabController _tabController = TabController(length: 2, vsync: this);
    String username = storage.getItem('username');
    String usertype = storage.getItem('usertype');
    int isOnline = storage.getItem('isOnline');
    String userId = storage.getItem("userId");

    String imagePath = "";
    final picker = ImagePicker();
    bool isPickedImage = false;
    bool isNetworkImage = true;
    bool isEditing = false;

    Future getImage() async {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      setState(() {
        if (pickedFile != null) {
          imagePath = pickedFile.path;
          isPickedImage = true;
          isNetworkImage = false;
          isEditing = true;
        } else {
          print('No image selected.');
          isPickedImage = false;
          isNetworkImage = true;
          isEditing = false;
        }
      });
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("Welcome " + username),
        ),
        body: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: TabBar(
                controller: _tabController,
                labelColor: ColorConstants.customPrimaryColor,
                unselectedLabelColor: ColorConstants.customThirdSecondaryColor,
                tabs: const [
                  Tab(text: "Messages"),
                  Tab(text: "Profile"),
                ],
              ),
            ),
            Container(
              width: double.maxFinite,
              height: MediaQuery.of(context).size.height / 2,
              child: TabBarView(
                controller: _tabController,
                children: [
                  FutureBuilder(
                    future: APIService.getMessageListWithReceiverId(userId),
                    builder: (BuildContext context,
                        AsyncSnapshot<MessageListResponseModel> snapshot) {
                      if (snapshot.hasData && snapshot.data?.result != null) {
                        return ListView.builder(
                            itemCount: snapshot.data!.result.length,
                            itemBuilder: (BuildContext context, int index) {
                              return ListTile(
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => ChatDetailPage(
                                      receiverUserName: snapshot.data!
                                          .result[index].messageSenderUsername,
                                      receiverUserId: snapshot
                                          .data!.result[index].messageSenderId,
                                      isReceiverOnline: 1,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  snapshot.data!.result[index]
                                      .messageSenderUsername,
                                  style: const TextStyle(
                                      fontFamily: 'Source Sans Pro',
                                      fontSize: 18.0,
                                      color: ColorConstants.customPrimaryColor,
                                      fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  snapshot.data!.result[index].message,
                                  style: const TextStyle(
                                      fontFamily: 'Source Sans Pro',
                                      fontSize: 16.0,
                                      color: ColorConstants.customPrimaryColor,
                                      fontWeight: FontWeight.normal),
                                ),
                              );
                            });
                      } else {
                        return const Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                  Container(
                    child: Builder(
                      builder: (context) => ListView(
                        physics: BouncingScrollPhysics(),
                        children: [
                          ProfileWidget(
                              onClicked: () {
                                print("Image Editing");
                                getImage();
                              },
                              isOnline: isOnline,
                              isNetworkImage: isNetworkImage,
                              imagePath: isPickedImage
                                  ? imagePath
                                  : "http://10.0.2.2:3000/uploads/" +
                                      userId +
                                      "-profileImage.png"),
                          Center(
                            child: Column(
                              children: [
                                const SizedBox(height: 24),
                                Text(
                                  username,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 24),
                                ),
                                const SizedBox(height: 48),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 48),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'About',
                                        style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        "This user type is: " + usertype,
                                        style: const TextStyle(
                                            fontSize: 16, height: 1.4),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 20.0),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      print("Upload Image");
                                    },
                                    child: isEditing
                                        ? const Text('Submit')
                                        : const Text('Edit Profile'),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 20.0),
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      primary: Colors.red, // background
                                    ),
                                    onPressed: () {
                                      print("Log Out");
                                      APIService.logOut(LogOutRequestModel(
                                          username: username));
                                      Navigator.pushNamed(context, "/login");
                                    },
                                    child: Text('Log Out'),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
