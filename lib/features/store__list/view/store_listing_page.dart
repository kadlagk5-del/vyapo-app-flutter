import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import '../controller/store_controller.dart';
import '../widget/store_card.dart';

class StoreListingPage extends StatelessWidget {
  const StoreListingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = StoreController();

    return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: const Text('Store list'),
          backgroundColor: AppColors.otpInputBackgroundColor,
          foregroundColor: Colors.black87,
          elevation: 1,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 10,
          itemBuilder: (context, index) {
            final store = controller.stores[0];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: StoreCard(
                storeName: store["storeName"],
                categories: store["categories"],
                distance: store["distance"],
                rating: store["rating"],
                reviewCount: store["reviewCount"],
                imageUrl: store["imageUrl"],
              ),
            );
          },
        ),
        );
  }
}
