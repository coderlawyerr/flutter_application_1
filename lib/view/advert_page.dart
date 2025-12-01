import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/route.dart';
import 'package:flutter_application_1/model/model.item.dart';
import 'package:flutter_application_1/view/Message_page.dart';
import 'package:flutter_application_1/widget/%C4%B1lan_card.dart';

//benim ilanalrımm
class AdvertPage extends StatelessWidget {
  const AdvertPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text("Benim İlanlarım")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("ilanlar")
            .where("userId", isEqualTo: userId) // SADECE KENDİ İLANLARI
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("Henüz ilanınız yok."));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final item = Item.fromDoc(docs[index]);

              IlanCard(
                title: item.title,
                imageBase64: item.imageBase64,
                status: item.status,
                onMessageTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MessagaPage(
                        chatWithUserId: item.userId, // 🔹 ilan sahibi UID
                        ilanId: item.id, // 🔹 ilan ID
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
