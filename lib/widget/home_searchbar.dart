import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/appColor.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.gri,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: AppColors.kgri),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Eşya, konum ara... ',
                hintStyle: TextStyle(color: AppColors.kgri),
                border: InputBorder.none,
              ),
            ),
          ),
          Icon(Icons.camera_alt_outlined, color: AppColors.kgri),
        ],
      ),
    );
  }
}
