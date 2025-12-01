import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/appColor.dart';
import 'package:flutter_application_1/model/%C4%B1tem.dart';
import 'package:flutter_application_1/model/model.item.dart';

class ItemCard extends StatelessWidget {
  final Item item;

  const ItemCard({required this.item, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // İçerik kısmı
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Durum etiketi
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.navy,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item.status,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Başlık
                  Text(
                    item.title,
                    style: const TextStyle(
                      color: AppColors.kgri,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Konum
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.kgri,
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          item.location ?? 'Unknown location',
                          style: const TextStyle(
                            color: AppColors.kgri,
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Görsel (sağ üst)
            Positioned(
              right: 16,
              top: 16,
              bottom: 16,
              child: // ilanın Base64 resmini göstermek için
                  ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: item.imageBase64 != null
                    ? Image.memory(
                        base64Decode(item.imageBase64!),
                        fit: BoxFit.cover,
                      )
                    : Container(
                        height: 180,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.image, size: 40),
                      ),
              ),
            ),

            // Ek ikonlar (saat, menü)
            Positioned(
              top: 16,
              right: 148, // Görselin sol tarafına hizalı
              child: Row(
                children: const [
                  Icon(Icons.access_time, color: AppColors.kgri, size: 16),
                  SizedBox(width: 8),
                  Icon(Icons.more_vert, color: AppColors.kgri, size: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
