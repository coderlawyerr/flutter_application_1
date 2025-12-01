// import 'package:cloud_firestore/cloud_firestore.dart';

// class Item {
//   final String title;
//   final String desc;
//   final String location;
//   final String imageBase64;
//   final String status;

//   Item({
//     required this.title,
//     required this.desc,
//     required this.location,
//     required this.imageBase64,
//     required this.status,
//   });

//   factory Item.fromDoc(DocumentSnapshot doc) {
//     final data = doc.data() as Map<String, dynamic>?;

//     return Item(
//       title: data?['title'] ?? "",
//       desc: data?['desc'] ?? "Açıklama yok",
//       location: data?['location'] ?? "Konum belirtilmemiş",
//       imageBase64: data?['imageBase64'] ?? "",
//       status: data?['status'] ?? "",
//     );
//   }
// }
