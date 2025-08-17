import 'package:flutter/material.dart';

class GoodsBar extends StatelessWidget {
  const GoodsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Column(
        children: [
          SizedBox(
            height: 45,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Иван',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              SizedBox(width: 8),
              Image.asset(
                'lib/assets/icons/profile_icon.png',
                width: 28,
                height: 28,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
