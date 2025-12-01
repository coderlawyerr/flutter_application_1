
import 'dart:io';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreateAdPage extends StatefulWidget {
  const CreateAdPage({super.key});

  @override
  State<CreateAdPage> createState() => _CreateAdPageState();
}

class _CreateAdPageState extends State<CreateAdPage> {
  File? _image;
  final picker = ImagePicker();

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final locationController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    locationController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (picked != null) {
      setState(() => _image = File(picked.path));
    }
  }

  Future<String> imageToBase64(File image) async {
    final bytes = await image.readAsBytes();
    return base64Encode(bytes);
  }

  Future<void> _saveAd() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("İlan oluşturmak için giriş yapmalısınız.")),
      );
      return;
    }

    if (_image == null || titleController.text.trim().isEmpty || locationController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lütfen fotoğraf, başlık ve konum girin.")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final imageBase64 = await imageToBase64(_image!);

      // 🔹 Firestore'a ilan kaydet
      await FirebaseFirestore.instance.collection("ilanlar").add({
        "title": titleController.text.trim(),
        "desc": descController.text.trim(),
        "location": locationController.text.trim(),
        "imageBase64": imageBase64,
        "status": "KAYIP",
        "createdAt": Timestamp.now(),
        "ownerId": currentUser.uid, // ✅ ownerId ile kaydediyoruz
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("İlan başarıyla oluşturuldu!")),
      );

      titleController.clear();
      descController.clear();
      locationController.clear();
      setState(() => _image = null);

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Hata oluştu: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("İlan Oluştur"),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            InkWell(
              onTap: pickImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: _image == null
                    ? const Center(child: Icon(Icons.add_a_photo, size: 40))
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(_image!, fit: BoxFit.cover),
                      ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Başlık"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: "Açıklama"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(
                labelText: "Konum",
                suffixIcon: Icon(Icons.location_on),
              ),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : ElevatedButton(
                    onPressed: _saveAd,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("İlanı Oluştur"),
                  ),
          ],
        ),
      ),
    );
  }
}
