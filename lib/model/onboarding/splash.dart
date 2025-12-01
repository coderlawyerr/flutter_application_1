import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_application_1/view/home_page.dart';
import 'package:flutter_application_1/view/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Hoplama animasyonu
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0, end: -20).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // 3 saniye sonra LoginPage'e yönlendir
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => LoginPage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 115, 191, 254), Color(0xFFBBDEFB), Color(0xFFFFFFFF)], // Açık mavi → beyaz
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Hoplayan ikon
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _animation.value),
                    child: Icon(
                      Icons.location_on,
                      size: screenWidth * 0.25,
                      color: const Color(0xFF1565C0), // Güven veren koyu mavi
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // Yazı animasyonu
              AnimatedTextKit(
                animatedTexts: [
                  TyperAnimatedText(
                    'EŞYAM NEREDE?',
                    textStyle: TextStyle(
                      fontSize: screenWidth / 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87, // Kolay okunabilir
                    ),
                  ),
                ],
                totalRepeatCount: 1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
