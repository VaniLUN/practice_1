import 'package:flutter/material.dart';

class ProfileBar extends StatelessWidget {
  const ProfileBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: EdgeInsets.fromLTRB(20, 45, 20, 20),
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).pushNamed(
            '/profileedit',
          );
        },
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color.fromRGBO(255, 255, 255, 0.2),
          ),
          child: Icon(Icons.edit, color: Colors.white),
        ),
      ),
    );
  }
}
