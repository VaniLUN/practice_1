import 'package:flutter/material.dart';
import 'package:mobile_app/features/profile_edit/widgets/profile_edit_avatar.dart';
import 'package:mobile_app/features/profile_edit/widgets/profile_edit_bar.dart';
import 'package:mobile_app/features/profile_edit/widgets/profile_edit_button.dart';
import 'package:mobile_app/features/profile_edit/widgets/profile_edit_fields.dart';

//***************ЭКРАН РЕДАКТИРОВАНИЯ ПРОФИЛЯ******************/
class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0500FF), Color.fromARGB(255, 255, 255, 255)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                ProfileEditBar(),
                ProfileEditAvatar(),
                ProfileEditFields(),
              ],
            ),
            ProfileEditButton(),
          ],
        ),
      ),
    );
  }
}
