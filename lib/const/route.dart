import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/Message_page.dart';
import 'package:flutter_application_1/view/chatlistpage.dart';
import 'package:flutter_application_1/view/createadpage.dart';
import 'package:flutter_application_1/view/home_page.dart';
import 'package:flutter_application_1/view/login_page.dart';
import 'package:flutter_application_1/view/phone_page.dart';
import 'package:flutter_application_1/view/register_page.dart';

class AppRoutes {
  // Route isimleri

  static const String login = '/login';
  static const String register = '/register';
  static const String reset = '/reset';
  static const String home = '/home';
  static const String createAd = '/createAd';
  static const String mesajlasma = '/mesajlasma';
  static const String chatList = '/chatList';
  // Route map
  static final Map<String, Widget Function(BuildContext)> _routes = {
    login: (_) => LoginPage(),
    register: (_) => const RegisterPage(),
    reset: (_) => ResetPasswordPage(),
    home: (_) => HomePage(),
    createAd: (_) => const CreateAdPage(),
    chatList:(_)=> ChatListPage(),
    mesajlasma: (_) => const MessagaPage(
          chatWithUserId: '',
          ilanId: '',
        ), // Yeni sayfa
  };
  // Route oluşturucu

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final builder = _routes[settings.name];
    if (builder != null) {
      return MaterialPageRoute(builder: builder);
    } else {
      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(child: Text('Sayfa bulunamadı')),
        ),
      );
    }
  }
}
