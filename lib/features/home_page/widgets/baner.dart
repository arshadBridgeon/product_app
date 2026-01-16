import 'package:flutter/material.dart';

class BannerCarousel extends StatelessWidget {
  final double height;

  const BannerCarousel({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: PageView(
        children: const [
          Image(
              image: AssetImage('assets/images/add1.avif'),
              fit: BoxFit.cover),
          Image(
              image: AssetImage('assets/images/Sweets.webp'),
              fit: BoxFit.cover),
          Image(
              image: AssetImage('assets/images/add1.avif'),
              fit: BoxFit.cover),
        ],
      ),
    );
  }
}
