import 'package:flutter/material.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_fonts.dart';
class CustomProfileHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? image;
  final Widget? actionIcon;
  final bool hasShadow;
  final VoidCallback? onImageTap;

  const CustomProfileHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.image,
    this.actionIcon,
    this.hasShadow = false,
    this.onImageTap,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Row(
      children: [
        GestureDetector(
          onTap: onImageTap,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: hasShadow ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ] : null,
          ),
          child: CircleAvatar(
            radius: screenWidth * 0.08,
            backgroundImage: image != null && image!.startsWith('http')
                ? NetworkImage(image!) as ImageProvider
                : AssetImage(AppAssets.profile),
           // backgroundImage: AssetImage(image ?? AppAssets.profile),
          ),
        ),),
        SizedBox(width: screenWidth * 0.03),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppFonts.helloFont(context)),
              SizedBox(height: screenHeight*0.01,),
              Text(subtitle, style: AppFonts.descriptionFont(context)),
            ],
          ),
        ),
        if (actionIcon != null) actionIcon!,
      ],
    );
  }
}