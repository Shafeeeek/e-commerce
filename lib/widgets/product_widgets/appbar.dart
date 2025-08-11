import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class ProductAppBar extends StatelessWidget {
  const ProductAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: IconButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 114, 250, 2),
              padding: const EdgeInsets.all(15),
            ),
            icon: const Icon(Ionicons.chevron_back),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 169, 255, 10),
              padding: const EdgeInsets.all(15),
            ),
            icon: const Icon(Ionicons.share_social_outline),
          ),
          const SizedBox(width: 5),
          IconButton(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 143, 255, 15),
              padding: const EdgeInsets.all(15),
            ),
            icon: const Icon(Ionicons.heart_outline),
          ),
        ],
      ),
    );
  }
}
