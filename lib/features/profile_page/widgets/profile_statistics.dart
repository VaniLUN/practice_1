import 'package:flutter/material.dart';

class ProfileStatistics extends StatelessWidget {
  const ProfileStatistics({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _infoColumn("23", "заказа"),
            _infoColumn("3", "Избранных\nмагазина"),
          ],
        ),
        SizedBox(height: 15),
        _infoColumn("5", "предзаказов", alignCenter: true),
      ],
    );
  }

  Widget _infoColumn(String number, String label, {bool alignCenter = false}) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            alignCenter ? CrossAxisAlignment.center : CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(number,
              style: const TextStyle(
                  color: Colors.white, fontSize: 48, height: 0)),
          Text(
            label,
            style:
                const TextStyle(color: Colors.white, fontSize: 24, height: 0),
            textAlign: TextAlign.end,
          ),
        ],
      ),
    );
  }
}
