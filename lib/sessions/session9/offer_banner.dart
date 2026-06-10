import 'package:flutter/material.dart';

class OfferBanner extends StatelessWidget {

  final String imageUrl;
  final String offerText;

  const OfferBanner({
    super.key,
    required this.imageUrl,
    required this.offerText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Image.network(
            imageUrl,
            height: 60,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              offerText,
            ),
          ),
        ],
      ),
    );
  }
}