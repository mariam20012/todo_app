import 'package:flutter/material.dart';
import '../utils/app_assets.dart';
class CustomProfileOptions extends StatelessWidget {
  final String title;
  final String icon;
  final VoidCallback onTap;
  const CustomProfileOptions({super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFF838383).withOpacity(0.5)),
      ),
      child: ListTile(
        leading: Image.asset(icon ),
        title: Text(title) ,
        trailing: Image.asset(AppAssets.forwardArrowIcon) ,
        onTap: onTap,
      ),
    );
  }
}
