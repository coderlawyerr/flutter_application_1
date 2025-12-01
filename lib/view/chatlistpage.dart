// chat_list_page.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/Message_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    if (currentUserId == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Sohbetler")),
        body: Center(child: Text("Mesajları görmek için giriş yapmalısınız.")),
      );
    }

    // 1. KULLANICININ DAHİL OLDUĞU TÜM CHAT'LERİ SORGULUYORUZ
    return Scaffold(
      appBar: AppBar(title: const Text("Sohbetleriniz")),
      body: StreamBuilder<QuerySnapshot>(
        // collectionGroup('chats'): Tüm ilanlardaki 'chats' alt koleksiyonlarını tarar.
        stream: FirebaseFirestore.instance
            .collectionGroup('chats')
            .where('users', arrayContains: currentUserId) // Kendi ID'mizin olduğu chat'leri filtreler
            .orderBy('lastMessageAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("Henüz aktif bir sohbetiniz yok."));
          }

          final chatDocs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: chatDocs.length,
            itemBuilder: (context, index) {
              final chatDoc = chatDocs[index];
              final chatData = chatDoc.data() as Map<String, dynamic>;

              final ilanId = chatData['ilanId'] as String;
              final users = chatData['users'] as List;
              final lastMessage = chatData['lastMessage'] ?? "Mesaj yok";

              // Kendi ID'miz dışındaki kişinin ID'sini buluyoruz (Karşıdaki kullanıcı)
              final otherUserId = users.firstWhere((uid) => uid != currentUserId);

              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text("Sohbet (Kullanıcı ID: $otherUserId)"), // Kime ait olduğu
                subtitle: Text(lastMessage), // Son mesajı
                onTap: () {
                  // ✅ MessagaPage'e doğru parametrelerle geçiş
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MessagaPage(
                        chatWithUserId: otherUserId, // Arkadaşınızın ID'si
                        ilanId: ilanId, // İlanın ID'si
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
