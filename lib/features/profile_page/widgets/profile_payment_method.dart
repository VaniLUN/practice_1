import 'package:flutter/material.dart';

class ProfilePaymentMethod extends StatefulWidget {
  const ProfilePaymentMethod({super.key});

  @override
  State<ProfilePaymentMethod> createState() => _ProfilePaymentMethodState();
}

class _ProfilePaymentMethodState extends State<ProfilePaymentMethod> {
  String selectedCard = 'visa ***0345';
  final List<String> cards = ['visa ***0345', 'visa ***1111'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Способы оплаты',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          SizedBox(height: 5),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: DropdownButton<String>(
              value: selectedCard,
              dropdownColor: Color.fromRGBO(5, 0, 255, 1),
              underline: SizedBox(),
              icon: Icon(Icons.expand_more, color: Colors.white),
              style: TextStyle(color: Colors.white),
              isExpanded: true,
              selectedItemBuilder: (BuildContext context) {
                return cards.map((card) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Основной способ оплаты | $card",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  );
                }).toList();
              },
              items: cards.map((card) {
                return DropdownMenuItem<String>(
                  value: card,
                  child: Text(card),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCard = value!;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
