import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: const [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage('assets/images/g1.jpg'),
          ),
          SizedBox(height: 4),
          Text(
            "Category",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
