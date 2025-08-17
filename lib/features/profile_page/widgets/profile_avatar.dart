import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 90,
          backgroundImage: AssetImage('lib/assets/images/travis1.jpg'),
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          'Travis Scott',
          style: TextStyle(fontSize: 24),
        ),
        SizedBox(height: 45),
      ],
    );
  }
}
