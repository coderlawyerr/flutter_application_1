import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/bottombar.dart';
import 'package:flutter_application_1/view/Createloss_page.dart';
import 'package:flutter_application_1/view/Message_page.dart';
import 'package:flutter_application_1/view/losess_page.dart';
import 'package:flutter_application_1/view/advert_page.dart';
import 'package:flutter_application_1/view/profil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  // Sayfalar
  final List<Widget> _pages = [
    MyHomePage(), //kayıp oluştur

    // LossListPage(), //kayıplar sayfası
    MessagaPage(
      chatWithUserId: '',
      ilanId: '',
    ),
    AdvertPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
