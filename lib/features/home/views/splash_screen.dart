
import 'package:flutter/material.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_assets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3),(){
      if (context.mounted){
        Navigator.pushReplacementNamed(context, AppRoutes.welcome);
      }
    });
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.logo,
              width : screenWidth*0.9,
            fit: BoxFit.contain,
        ),
        ]
        ),
      )
    );
  }
}
