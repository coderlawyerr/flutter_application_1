// MyHomePage.dart (DÜZELTİLMİŞ HALİ)

import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/appColor.dart';
import 'package:flutter_application_1/model/model.item.dart'; // Güncel Item modeliniz
import 'package:flutter_application_1/view/Message_page.dart';
import 'package:flutter_application_1/widget/home_action_button.dart';
import 'package:flutter_application_1/widget/home_category_strip.dart';
import 'package:flutter_application_1/widget/home_searchbar.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('ilanlar').orderBy('createdAt', descending: true).snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(child: Text("Henüz ilan yok."));
              }

              // İlanları Item modeline dönüştürürken doc.id'nin ve ownerId'nin doğru alındığından emin olun
              final items = snapshot.data!.docs.map((doc) => Item.fromDoc(doc)).toList();

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    backgroundColor: Colors.transparent,
                    floating: true,
                    snap: true,
                    title: const HomeSearchBar(),
                    elevation: 0,
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          const Text(
                            'Bana Yakın',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: AppColors.lacivert,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Son 24 saatte bulunanlar',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 24),
                          const HomeCategoryStrip(),
                          const SizedBox(height: 24),
                          // İlan Kartları
                          ...items.map((item) => _buildItemCard(context, item)).toList(),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          // Hızlı Eylem Butonunu Konumlandır
          const Positioned(
            bottom: 24,
            right: 24,
            child: HomeActionButtons(),
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(BuildContext context, Item item) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final bool isMyOwnAd = currentUserId == item.ownerId;
    final statusColor = item.status == 'KAYIP' ? Colors.redAccent : Colors.green;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: item.imageBase64.isNotEmpty
                      ? Image.memory(
                          base64Decode(item.imageBase64),
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          height: 180,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.photo_size_select_actual, size: 40, color: Colors.grey),
                        ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item.status,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16),
                      const SizedBox(width: 4),
                      Text(item.location),
                    ],
                  ),
                ],
              ),
            ),
            if (currentUserId != null && !isMyOwnAd && item.ownerId.isNotEmpty && item.id.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MessagaPage(
                          chatWithUserId: item.ownerId, // ilan sahibi
                          ilanId: item.id,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.message),
                  label: const Text('Mesaj Gönder'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}