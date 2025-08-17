import 'package:flutter/material.dart';
import 'package:mobile_app/features/profile_page/widgets/profile_avatar.dart';
import 'package:mobile_app/features/profile_page/widgets/profile_bar.dart';
import 'package:mobile_app/features/profile_page/widgets/profile_payment_method.dart';
import 'package:mobile_app/features/profile_page/widgets/profile_statistics.dart';
import 'package:mobile_app/features/profile_page/widgets/profile_tilelist.dart';

//*********************ЭКРАН ПРОФИЛЯ***********************/
class ProfilePageScreen extends StatefulWidget {
  const ProfilePageScreen({super.key});

  @override
  State<ProfilePageScreen> createState() => _ProfilePageScreenState();
}

class _ProfilePageScreenState extends State<ProfilePageScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ProfileBar(),
          ProfileAvatar(),
          ProfilePaymentMethod(),
          ProfileStatistics(),
          ProfileTilelist(),
        ],
      ),
    );
  }
}
