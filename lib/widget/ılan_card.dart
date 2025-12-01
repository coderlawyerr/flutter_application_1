import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/route.dart';

class IlanCard extends StatelessWidget {
  final String title;
  final String imageBase64;
  final String status;
  final bool isCompleted;
  final VoidCallback? onTap;
  final VoidCallback? onMessageTap; // İletişime Geç butonu için

  const IlanCard({
    super.key,
    required this.title,
    required this.imageBase64,
    required this.status,
    this.isCompleted = false,
    this.onTap,
    this.onMessageTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isCompleted ? Colors.green.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              blurRadius: 8,
              color: Colors.grey.shade300,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            // FOTOĞRAF
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.memory(
                base64Decode(imageBase64),
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 12),

            // BAŞLIK + STATUS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    status,
                    style: TextStyle(
                      color: isCompleted ? Colors.green : Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // İLETİŞİME GEÇ BUTONU
                  ElevatedButton(
                    onPressed: onMessageTap ??
                        () {
                          // Varsayılan yönlendirme (Mesajlaşma sayfası)
                          Navigator.pushNamed(context, AppRoutes.mesajlasma);
                        },
                    child: const Text('İletişime Geç'),
                  ),
                ],
              ),
            ),

            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
