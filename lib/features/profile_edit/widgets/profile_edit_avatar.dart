import 'package:flutter/material.dart';

class ProfileEditAvatar extends StatelessWidget {
  const ProfileEditAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        children: [
          CircleAvatar(
            radius: 90,
            backgroundImage: AssetImage('lib/assets/images/travis1.jpg'),
          ),
          Center(
            child: Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.camera_alt,
                color: Colors.white,
                size: 50,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
