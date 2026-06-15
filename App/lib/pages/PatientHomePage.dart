import 'dart:io';
import 'package:doctorpatientapp/constants/ColorConstants.dart';
import 'package:doctorpatientapp/models/DoctorResponseModel.dart';
import 'package:doctorpatientapp/models/LogOutRequestModel.dart';
import 'package:doctorpatientapp/models/MessageListResponseModel.dart';
import 'package:doctorpatientapp/pages/ChatDetailPage.dart';
import 'package:doctorpatientapp/services/APIService.dart';
import 'package:doctorpatientapp/widgets/ProfileWidget.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:localstorage/localstorage.dart';

enum ImageSourceType { gallery, camera }

class PatientHomePage extends StatefulWidget {
  const PatientHomePage({Key? key}) : super(key: key);

  @override
  _PatientHomePageState createState() => _PatientHomePageState();
}

class _PatientHomePageState extends State<PatientHomePage>
    with TickerProviderStateMixin {
  TextEditingController searchController = TextEditingController();
  String _searchString = "";
  late String newSearchString;
  bool isPickedImage = false;
  bool isNetworkImage = true;
  String imagePath = "";
  final picker = ImagePicker();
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

  @override
  void initState() {
    searchController.addListener(() {
      setState(() {
        _searchString = "";
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final LocalStorage storage = LocalStorage('localstorage_app');
    TabController _tabController = TabController(length: 3, vsync: this);
    String username = storage.getItem('username');
    String usertype = storage.getItem('usertype');
    int isOnline = storage.getItem('isOnline');
    String userId = storage.getItem("userId");
    bool isOnlineBool;
    bool isIncluded;

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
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
                tabs: [
                  Tab(text: "Doctors"),
                  Tab(text: "Messages"),
                  Tab(text: "Profile"),
                ],
              ),
            ),
            SizedBox(
              width: double.maxFinite,
              height: MediaQuery.of(context).size.height / 1.5,
              child: TabBarView(
                controller: _tabController,
                children: [
                  FutureBuilder(
                    future: APIService.getDoctorList(),
                    builder: (BuildContext context,
                        AsyncSnapshot<DoctorResponseModel> snapshot) {
                      if (snapshot.hasData && snapshot.data?.result != null) {
                        return Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(8.0),
                              child: TextField(
                                textInputAction: TextInputAction.search,
                                controller: searchController,
                                onChanged: (value) {
                                  newSearchString = value;
                                  _searchString = newSearchString;
                                },
                                onEditingComplete: () => setState(() {
                                  _searchString = newSearchString;
                                }),
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.search),
                                ),
                              ),
                            ),
                            Expanded(
                                child: ListView.builder(
                                    itemCount: snapshot.data!.result.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      isIncluded = ((snapshot
                                              .data!.result[index].expertness
                                              .toLowerCase()
                                              .contains(_searchString
                                                  .toLowerCase())) ||
                                          (snapshot.data!.result[index].username
                                              .toLowerCase()
                                              .contains(_searchString
                                                  .toLowerCase())) ||
                                          (snapshot.data!.result[index]
                                              .departmentName
                                              .toLowerCase()
                                              .contains(_searchString
                                                  .toLowerCase())));
                                      if (snapshot
                                              .data!.result[index].isOnline ==
                                          1) {
                                        isOnlineBool = true;
                                      } else {
                                        isOnlineBool = false;
                                      }
                                      return isIncluded
                                          ? ListTile(
                                              onTap: () =>
                                                  Navigator.of(context).push(
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ChatDetailPage(
                                                    receiverUserName: snapshot
                                                        .data!
                                                        .result[index]
                                                        .username,
                                                    receiverUserId: snapshot
                                                        .data!
                                                        .result[index]
                                                        .userId,
                                                    isReceiverOnline: snapshot
                                                        .data!
                                                        .result[index]
                                                        .isOnline,
                                                  ),
                                                ),
                                              ),
                                              trailing: buildIsOnline(
                                                  isOnlineBool
                                                      ? Colors.green
                                                      : Colors.red),
                                              title: Text(
                                                snapshot.data!.result[index]
                                                        .username +
                                                    " - " +
                                                    snapshot.data!.result[index]
                                                        .departmentName,
                                                style: const TextStyle(
                                                    fontFamily:
                                                        'Source Sans Pro',
                                                    fontSize: 18.0,
                                                    color: ColorConstants
                                                        .customPrimaryColor,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              subtitle: Text(
                                                "Uzmanlik: " +
                                                    snapshot.data!.result[index]
                                                        .expertness,
                                                style: const TextStyle(
                                                    fontFamily:
                                                        'Source Sans Pro',
                                                    fontSize: 16.0,
                                                    color: ColorConstants
                                                        .customPrimaryColor,
                                                    fontWeight:
                                                        FontWeight.normal),
                                              ),
                                            )
                                          : Container();
                                    }))
                          ],
                        );
                      } else {
                        return const Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                  // getMessageListWithReceiverId
                  FutureBuilder(
                    future: APIService.getMessageListWithSenderId(userId),
                    builder: (BuildContext context,
                        AsyncSnapshot<MessageListResponseModel> snapshot) {
                      if (snapshot.hasData && snapshot.data?.result != null) {
                        return ListView.builder(
                            itemCount: snapshot.data!.result.length,
                            itemBuilder: (BuildContext context, int index) {
                              return ListTile(
                                title: Text(
                                  snapshot.data!.result[index]
                                      .messageReceiverUserName,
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
                                      APIService.uploadProfileImage(
                                          userId, imagePath);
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

  Widget buildIsOnline(Color color) => buildCircle(
        color: Colors.white,
        all: 3,
        child: buildCircle(
          color: color,
          all: 8,
          child: Container(
            height: 10,
            width: 10,
          ),
        ),
      );

  Widget buildCircle({
    required Widget child,
    required double all,
    required Color color,
  }) =>
      ClipOval(
        child: Container(
          padding: EdgeInsets.all(all),
          color: color,
          child: child,
        ),
      );
}
