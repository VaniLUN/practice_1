import 'package:flutter/material.dart';

class ProductDescription extends StatefulWidget {
  const ProductDescription({super.key, required this.description});

  final List<String> description;

  @override
  State<ProductDescription> createState() => _ProductDescriptionState();
}

class _ProductDescriptionState extends State<ProductDescription> {
  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Описание',
            style: TextStyle(fontSize: 14),
          ),
          SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.description[0],
                  style: TextStyle(fontSize: 20, letterSpacing: 0, height: 0),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  widget.description[1],
                  maxLines: expanded ? null : 4,
                  overflow:
                      expanded ? TextOverflow.visible : TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 20, letterSpacing: 0, height: 0),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          GestureDetector(
            onTap: () => setState(() => expanded = !expanded),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color.fromARGB((0.35 * 255).round(), 255, 255, 255),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    expanded ? 'Свернуть' : 'Читать далее',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 2),
                  Icon(
                    expanded ? Icons.chevron_left : Icons.chevron_right,
                    color: Colors.white,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
