// import 'package:flutter/material.dart';

// class StoreListingPage extends StatelessWidget {
//   const StoreListingPage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         title: const Text('Stores'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black87,
//         elevation: 1,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: 5,
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: const EdgeInsets.only(bottom: 12),
//             child: StoreCard(
//               storeName: 'Royale Vastram',
//               categories: 'Mens, Womens Store, Kids',
//               distance: '30 min away',
//               rating: 4.5,
//               reviewCount: index == 0 ? 25 : (index == 3 ? 8 : 12),
//               imageUrl: 'assets/store_image.jpg', // asset add kar app.yaml madhe
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class StoreCard extends StatelessWidget {
//   final String storeName;
//   final String categories;
//   final String distance;
//   final double rating;
//   final int reviewCount;
//   final String imageUrl;

//   const StoreCard({
//     Key? key,
//     required this.storeName,
//     required this.categories,
//     required this.distance,
//     required this.rating,
//     required this.reviewCount,
//     required this.imageUrl,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFF8E1),
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Store image
//               Container(
//                 width: 60,
//                 height: 60,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   color: Colors.grey[300],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.asset(
//                     imageUrl,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         color: Colors.grey[300],
//                         child: const Icon(
//                           Icons.store,
//                           color: Colors.grey,
//                           size: 30,
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),

//               // Store details
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       storeName,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       categories,
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.access_time,
//                           size: 16,
//                           color: Colors.green,
//                         ),
//                         const SizedBox(width: 4),
//                         Text(
//                           distance,
//                           style: const TextStyle(
//                             fontSize: 12,
//                             color: Colors.green,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               // Rating section
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: List.generate(5, (starIndex) {
//                       return Icon(
//                         Icons.star,
//                         size: 16,
//                         color: starIndex < rating.floor()
//                             ? Colors.amber
//                             : Colors.grey[300],
//                       );
//                     }),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     '$reviewCount Reviews',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),

//           const SizedBox(height: 16),

//           // Action buttons
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     print('Connect pressed for $storeName');
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     foregroundColor: Colors.black87,
//                     elevation: 0,
//                     side: BorderSide(color: Colors.grey[300]!),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                   ),
//                   child: const Text(
//                     'Connect',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     print('Rate And Review pressed for $storeName');
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.orange[100],
//                     foregroundColor: Colors.orange[800],
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                   ),
//                   child: const Text(
//                     'Rate And Review',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Store Listing',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const StoreListingPage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// void main() {
//   runApp(const MyApp());
// }
