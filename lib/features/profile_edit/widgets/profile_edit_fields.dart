import 'package:flutter/material.dart';

class ProfileEditFields extends StatefulWidget {
  const ProfileEditFields({super.key});

  @override
  State<ProfileEditFields> createState() => _ProfileEditFieldsState();
}

class _ProfileEditFieldsState extends State<ProfileEditFields> {
  final TextEditingController _controller1 =
      TextEditingController(text: 'Travis');
  final TextEditingController _controller2 =
      TextEditingController(text: 'Scott');

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 45, 0, 0),
      child: Column(
        children: [
          _textfield(_controller1, 'Имя'),
          _textfield(_controller2, 'Фамилия'),
        ],
      ),
    );
  }

  Widget _textfield(TextEditingController controller, String name) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: TextStyle(fontSize: 16)),
          SizedBox(
            height: 8,
          ),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              filled: true,
              fillColor: Color.fromRGBO(255, 255, 255, 0.4),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
