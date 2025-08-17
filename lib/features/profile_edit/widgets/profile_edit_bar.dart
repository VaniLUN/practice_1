import 'package:flutter/material.dart';

class ProfileEditBar extends StatelessWidget {
  const ProfileEditBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(10, 50, 0, 20),
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              width: 41,
              height: 41,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(255, 255, 255, 0.2),
              ),
              child: Center(
                child: Icon(
                  Icons.chevron_left,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Text(
            'Редактирование профиля',
            style: TextStyle(fontSize: 18),
          )
        ],
      ),
    );
  }
}
