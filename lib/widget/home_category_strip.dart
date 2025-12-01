import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget/%C4%B1temcategorychip.dart';

class HomeCategoryStrip extends StatelessWidget {
  const HomeCategoryStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Row(
        children: [
          ItemCategoryChip(label: 'Cüzdan', icon: Icons.account_balance_wallet_outlined),
          const SizedBox(width: 10), // 10 px boşluk

          ItemCategoryChip(label: 'Anahtar', icon: Icons.vpn_key_outlined),
          const SizedBox(width: 10), // 10 px boşluk
          ItemCategoryChip(label: 'Telefon', icon: Icons.phone_android_outlined),
          const SizedBox(width: 10), // 10 px boşluk
          ItemCategoryChip(label: 'Evcil', icon: Icons.pets_outlined),
          const SizedBox(width: 10), // 10 px boşluk
          ItemCategoryChip(label: 'Diğer', icon: Icons.more_horiz),
        ],
      ),
    );
  }
}
