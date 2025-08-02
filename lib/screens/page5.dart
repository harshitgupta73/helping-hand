import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';

class Page5 extends StatelessWidget {
  const Page5({super.key});

  Future<void> launchWhatsApp({
    required String phone,
    required String message,
  }) async {
    final url = Uri.parse(
      'whatsapp://send?phone=+91$phone&text=${Uri.encodeComponent(message)}',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      final fallbackUrl = Uri.parse(
        'https://api.whatsapp.com/send?phone=91$phone&text=${Uri.encodeComponent(message)}',
      );
      if (await canLaunchUrl(fallbackUrl)) {
        await launchUrl(fallbackUrl, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch WhatsApp';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Get your QR",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppThemeColor.secondaryColor,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.qr_code,
                size: 200,
                color: AppThemeColor.secondaryColor,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: 200,
                child: ElevatedButton(
                  onPressed: () async {
                    await launchWhatsApp(
                      phone: "01169269569",
                      message: "I want my QR !!",
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(6),
                    ),
                    elevation: 4,
                    backgroundColor: AppThemeColor.backGroundColor,
                  ),
                  child: Text(
                    "Get your QR",
                    style: TextStyle(color: AppThemeColor.secondaryColor),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
