// model.item.dart (Düzeltilmiş)
import 'package:cloud_firestore/cloud_firestore.dart';

class Item {
  final String id;
  final String title;
  final String imageBase64;
  final String status;
  final String location;
  final String ownerId; // 🔹 Yeni

  Item({
    required this.id,
    required this.title,
    required this.imageBase64,
    required this.status,
    required this.location,
    required this.ownerId,
  });

  factory Item.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Item(
      id: doc.id,
      title: (data['title'] as String?) ?? '',
      imageBase64: (data['imageBase64'] as String?) ?? '',
      status: (data['status'] as String?) ?? '',
      location: (data['location'] as String?) ?? '',
      // 🚨 Dikkat: Firestore'da 'userId' veya 'ownerId' olarak kaydettiğinizden emin olun.
      // Firebase'de 'userId' olarak kaydettiyseniz, buradan onu okumalısınız.
      ownerId: (data['ownerId'] as String?) ?? (data['userId'] as String?) ?? '',
    );
  }

  // 1. Yol: Eğer `MyHomePage`'deki eski kodları değiştirmek istemiyorsanız,
  // uyumluluk için `userId` getter'ını `ownerId`'ye yönlendirin:
  String get userId => ownerId;

  // 2. Yol: Eğer modelinizde sadece `ownerId` kullanmak istiyorsanız,
  // bu getter'ı tamamen silin ve aşağıdaki 2. adımı uygulayın. (En temizi budur.)
}
