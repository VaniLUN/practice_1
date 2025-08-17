import 'package:flutter/material.dart';

class ProfileTilelist extends StatelessWidget {
  const ProfileTilelist({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> arrIcon = [
      {
        'icon': Icons.star,
        'title': 'Оценить приложение',
      },
      {
        'icon': Icons.help_outline,
        'title': 'Поддержка',
      },
      {
        'icon': Icons.book_outlined,
        'title': 'Политика конфиденциальности',
      },
    ];
    return SizedBox(
      height: 190,
      child: ListView.separated(
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(
              arrIcon[index]['icon'],
              color: Colors.white,
            ),
            title: Text(
              arrIcon[index]['title'],
              style: TextStyle(color: Colors.white),
            ),
            minVerticalPadding: 0,
            minTileHeight: 0,
          );
        },
        separatorBuilder: (context, index) {
          return Divider(
            color: Colors.white,
            indent: 8,
            endIndent: 8,
          );
        },
        itemCount: 3,
      ),
    );
  }
}
