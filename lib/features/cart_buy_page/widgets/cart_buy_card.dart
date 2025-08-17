import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mobile_app/features/profile_page/widgets/profile_payment_method.dart';

class CartBuyCard extends StatefulWidget {
  const CartBuyCard({super.key, required this.sum});

  final int sum;

  @override
  State<CartBuyCard> createState() => _CartBuyCardState();
}

class _CartBuyCardState extends State<CartBuyCard> {
  final formatter = NumberFormat.decimalPattern('ru_RU');
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 16, 0, 4),
      margin: EdgeInsets.fromLTRB(8, 50, 8, 4),
      decoration: BoxDecoration(
        color: Color.fromRGBO(255, 255, 255, 0.4),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 16,
            ),
            child: SizedBox(
              height: 80,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'lib/assets/images/nike2.jpg',
                      width: 130,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(
                    width: 12,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('NILE AIR FORECE 1 HIGH',
                          style: TextStyle(fontSize: 16)),
                      Text('размер 42', style: TextStyle(fontSize: 16)),
                      Text('1 шт.', style: TextStyle(fontSize: 16)),
                    ],
                  )
                ],
              ),
            ),
          ),
          Container(
            height: 1,
            color: Colors.white,
            margin: EdgeInsets.fromLTRB(50, 4, 50, 11),
          ),
          Align(
              alignment: Alignment.centerRight,
              child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text('14 399 Р.'))),
          SizedBox(height: 24),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Адрес доставки', style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                _buildTextField('Улица'),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: _buildTextField('Дом')),
                    SizedBox(width: 16),
                    Expanded(child: _buildTextField('Квартира')),
                  ],
                ),
                SizedBox(height: 24),
                _buildTextField('Комментарий для курьера', maxLines: 3),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 100),
            child: const Divider(
              color: Colors.white,
              height: 32,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(4),
            child: ProfilePaymentMethod(),
          ),
          SizedBox(height: 32),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: const Divider(
              color: Colors.white,
              height: 32,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'ИТОГ: ${formatter.format(widget.sum)} рублей',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hint,
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(
          height: 5,
        ),
        TextField(
          maxLines: maxLines,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white54),
            filled: true,
            fillColor: Color.fromRGBO(255, 255, 255, 0.5),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
