import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/appColor.dart';
import 'package:flutter_application_1/const/route.dart';
import 'package:flutter_application_1/const/services/auth_services.dart';
import 'package:flutter_application_1/controller/textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0, end: -15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Animasyonlu logo
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _animation.value),
                  child: const Icon(
                    Icons.location_on,
                    size: 80,
                    color: AppColors.navy,
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            // Başlık
            const Text(
              "Hoş Geldiniz 👋",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Lütfen hesabınıza giriş yapın",
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 40),

            // E-Posta TextField
            MyCustomTextField(
              hintText: 'E-Postanızı yazınız',
              controller: emailController,
            ),
            const SizedBox(height: 20),

            // Şifre TextField
            MyCustomTextField(
              hintText: 'Şifrenizi giriniz',
              obscureText: true,
              controller: passwordController,
            ),

            const SizedBox(height: 30),

            // 🌈 Gradient GİRİŞ YAP Butonu
            SizedBox(
              width: size.width * 0.8,
              height: 55,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.navy, Color(0xFF7FB4FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () async {
                    ////boss olupo olmadıgının kontrolu
                    final auth = AuthService();
                    final email = emailController.text.trim();
                    final password = passwordController.text.trim();

                    final result = await auth.login(email, password);

                    if (result == null) {
                      // Giriş başarılı
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Giriş başarılı ✅")),
                      );
                      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(result as String)),
                      );
                    }
                  },
                  child: const Text(
                    "GİRİŞ YAP",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Divider
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              onPressed: () async {
                try {
                  final result = await AuthService().signInWithGoogle();

                  if (result == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Google ile giriş başarılı ✅")),
                    );
                    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                  } else {
                    // Firebase'den gelen özel hata mesajını göster
                    print("Firebase Hatası: $result");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(result)),
                    );
                  }
                } catch (e, stack) {
                  print("🔥 Google login sırasında hata oluştu: $e");
                  print("🧩 Stack trace: $stack");
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Bir hata oluştu: $e")),
                  );
                }
              },
              icon: Image.asset('assets/google.png', height: 24),
              label: const Text(
                "Google ile Giriş Yap",
                style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
              ),
            ),

            Row(
              children: const [
                Expanded(child: Divider(thickness: 1, color: Colors.grey)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text("veya"),
                ),
                Expanded(child: Divider(thickness: 1, color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 20),

            // Kayıt Ol
            TextButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed(AppRoutes.register);
              },
              child: const Text.rich(
                TextSpan(
                  text: "Hesabınız yok mu? ",
                  style: TextStyle(color: Colors.black54),
                  children: [
                    TextSpan(
                      text: "Kaydolun",
                      style: TextStyle(
                        color: AppColors.navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
