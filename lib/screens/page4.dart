import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';

class Page4 extends StatelessWidget {
  const Page4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contact Us", style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,color: Colors.white),),
        backgroundColor: AppThemeColor.secondaryColor,
      ),
      body: SafeArea(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20,),
          Image.asset('assets/contact.png',fit: BoxFit.cover,),
          const SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SelectableText("Location : Ward No 13, Nirala Nagar, India 273155"),
          ),
          const SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GestureDetector(onTap:() async {
              final uri = Uri(scheme: 'tel', path: "01169269569");
              if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
              }
            },child: Text("Phone No : 01169269569")),
          ),
          const SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GestureDetector(onTap:() async {
              final uri = Uri(scheme: 'mailto', path: "helpinghandqr@gmail.com",);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              } else {
                throw 'Could not launch email client';
              }
            },child: Text("Email : helpinghandqr@gmail.com")),
          )
        ],
      )),
    );
  }
}