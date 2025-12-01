// home_action_button.dart (DÜZELTİLMİŞ VE BASİTLEŞTİRİLMİŞ VERSİYON)

import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/appColor.dart';
import 'package:flutter_application_1/const/route.dart';

class HomeActionButtons extends StatelessWidget {
  const HomeActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    // ❌ Positioned widget'ını kullanmıyoruz, çünkü MyHomePage'da Stack içinde sarılı.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Yuvarlak Artı Butonu
        Transform.translate(
          // Alt navigasyon barı varsa üstüne konumlandırmak için hafifçe yukarı kaydırıyoruz.
          offset: const Offset(0, -20),
          child: FloatingActionButton(
            heroTag: 'add_main',
            onPressed: () {
              // 🎯 TIKLANDIĞINDA DOĞRUDAN İLAN OLUŞTURMA SAYFASINA GİT
              Navigator.pushNamed(context, AppRoutes.createAd);
            },
            backgroundColor: AppColors.navy,
            // Butonu görseldeki gibi büyük yapmak için boyutu artırıyoruz
            shape: const CircleBorder(),
            elevation: 4,
            child: const Icon(Icons.add, size: 40, color: AppColors.gri),
          ),
        ),
      ],
    );
  }
}
