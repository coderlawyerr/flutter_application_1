import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/appColor.dart';

class ItemCategoryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const ItemCategoryChip({super.key, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return (Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: AppColors.primaryDark.withOpacity(0.1),
          child: Icon(icon, color: AppColors.primary, size: 28),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: AppColors.kgri, fontWeight: FontWeight.w500))
      ],
    ));
  }
}
