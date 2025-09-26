import 'package:vyapo_app/utils/constants/app_images.dart';

class Product {
  final String img;
  final String title;
  final String price;
  final String rating;
  final String reviews;

  Product({
    required this.img,
    required this.title,
    required this.price,
    required this.rating,
    required this.reviews,
  });
}

class ProductController {
  static List<Product> getProducts() {
    return [
      Product(
        img: AppImages.wash1,
        title: "Cotton Slim Fit Shirt",
        price: "₹199",
        rating: "4.2",
        reviews: "32",
      ),
      Product(
        img: AppImages.wash2,
        title: "Plain Cotton Shirt",
        price: "₹249",
        rating: "3.9",
        reviews: "20",
      ),
      Product(
        img: AppImages.wash3,
        title: "Checked Cotton Shirt",
        price: "₹349",
        rating: "4.6",
        reviews: "42",
      ),
      Product(
        img: AppImages.wash4,
        title: "Formal Cotton Shirt",
        price: "₹399",
        rating: "4.1",
        reviews: "28",
      ),
      Product(
        img: AppImages.wash5,
        title: "Party Wear Cotton Shirt",
        price: "₹499",
        rating: "4.7",
        reviews: "60",
      ),
      Product(
        img: AppImages.wash6,
        title: "Casual Yellow Shirt",
        price: "₹299",
        rating: "4.0",
        reviews: "15",
      ),
      Product(
        img: AppImages.wash6,
        title: "Casual Yellow Shirt",
        price: "₹299",
        rating: "4.0",
        reviews: "15",
      ),
      Product(
        img: AppImages.wash4,
        title: "Formal Cotton Shirt",
        price: "₹399",
        rating: "4.1",
        reviews: "28",
      ),
    ];
  }
}
