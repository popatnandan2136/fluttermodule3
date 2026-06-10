import 'package:flutter/material.dart';
import 'offer_banner.dart';

class OfferBannerScreen extends StatelessWidget {
  const OfferBannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Session 9 - Offer Banner"),
      ),
      body: const Center(
        child: OfferBanner(
          imageUrl: "https://picsum.photos/100",
          offerText: "Flat 50% OFF",
        ),
      ),
    );
  }
}