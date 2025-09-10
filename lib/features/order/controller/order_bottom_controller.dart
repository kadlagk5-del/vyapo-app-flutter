import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';

class OrderHistoryController extends GetxController {
  var searchText = ''.obs;

  void setSearchText(String value) {
    searchText.value = value;
  }

  final List<Map<String, dynamic>> products = [
    {
      "deliveryDate": "Jun 28",
      "productName": "BarDoe Men's Linen Shirt",
      "rating": 5.0,
      "hasReview": true,
      "img": AppImages.wash1,
    },
    {
      "deliveryDate": "Jun 29",
      "productName": "Classic Blue Shirt",
      "rating": 4.0,
      "hasReview": false,
      "img": AppImages.wash2,
    },
    {
      "deliveryDate": "Jul 01",
      "productName": "Light Blue Shirt",
      "rating": 4.5,
      "hasReview": false,
      "img": AppImages.wash3,
    },
    {
      "deliveryDate": "Jul 02",
      "productName": "Casual White Shirt",
      "rating": 4.0,
      "hasReview": true,
      "img": AppImages.wash4,
    },
    {
      "deliveryDate": "Jul 03",
      "productName": "Formal Grey Shirt",
      "rating": 3.5,
      "hasReview": false,
      "img": AppImages.wash5,
    },
    {
      "deliveryDate": "Jul 04",
      "productName": "Slim Fit Black Shirt",
      "rating": 5.0,
      "hasReview": true,
      "img": AppImages.wash6,
    },
    {
      "deliveryDate": "Jun 28",
      "productName": "BarDoe Men's Linen Shirt",
      "rating": 5.0,
      "hasReview": true,
      "img": AppImages.wash1,
    },
    {
      "deliveryDate": "Jun 29",
      "productName": "Classic Blue Shirt",
      "rating": 4.0,
      "hasReview": false,
      "img": AppImages.wash2,
    },
    {
      "deliveryDate": "Jul 01",
      "productName": "Light Blue Shirt",
      "rating": 4.5,
      "hasReview": false,
      "img": AppImages.wash3,
    },
    {
      "deliveryDate": "Jul 02",
      "productName": "Casual White Shirt",
      "rating": 4.0,
      "hasReview": true,
      "img": AppImages.wash4,
    },
    {
      "deliveryDate": "Jul 03",
      "productName": "Formal Grey Shirt",
      "rating": 3.5,
      "hasReview": false,
      "img": AppImages.wash5,
    },
    {
      "deliveryDate": "Jul 04",
      "productName": "Slim Fit Black Shirt",
      "rating": 5.0,
      "hasReview": true,
      "img": AppImages.wash6,
    },
  ];
}
