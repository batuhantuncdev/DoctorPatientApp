import 'dart:io';

import 'package:flutter/material.dart';

class ProfileWidget extends StatelessWidget {
  final String imagePath;
  final bool isNetworkImage;
  final bool isEdit;
  final VoidCallback onClicked;
  final int isOnline;

  const ProfileWidget({
    Key? key,
    this.isEdit = false,
    required this.onClicked,
    required this.isOnline,
    required this.isNetworkImage,
    required this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = Colors.green;
    print("ImagePath:" + imagePath);
    return Center(
      child: Stack(
        children: [
          buildImage(),
          Positioned(
            bottom: 0,
            right: 4,
            child: buildEditIcon(color),
          ),
        ],
      ),
    );
  }

  Widget buildImage() {
    return GestureDetector(
      onTap: onClicked, // Image tapped
      child: isNetworkImage
          ? Image.network(
              imagePath, fit: BoxFit.cover, // Fixes border issues
              width: 110.0,
              height: 110.0,
            )
          : Image.file(
              File(imagePath),
              fit: BoxFit.cover, // Fixes border issues
              width: 110.0,
              height: 110.0,
            ),
    );
  }

  Widget buildEditIcon(Color color) => buildCircle(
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
