import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';

class QRScannerPage extends StatefulWidget {
  const QRScannerPage({super.key});

  @override
  State<QRScannerPage> createState() => _QRScannerPageState();
}

class _QRScannerPageState extends State<QRScannerPage> {
  bool scanned = false;
  Map<String, String> parsedData = {};
  List<String> numbers = [];

  final MobileScannerController controller = MobileScannerController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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

  void _onScanned(String data) {
    if (!scanned) {
      setState(() {
        scanned = true;
        parsedData = {};
        for (var line in data.split('\n')) {
          final parts = line.split(':');
          if (parts.length >= 2) {
            parsedData[parts[0].trim()] = parts.sublist(1).join(':').trim();
          }
        }

        final matches = RegExp(r'\d{10,}').allMatches(data);
        numbers = matches.map((m) => m.group(0)!).take(4).toList();
      });
    }
  }

  void _showNumberDialog(String number) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titlePadding: const EdgeInsets.only(
          top: 20,
          left: 24,
          right: 24,
          bottom: 10,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 24),
        actionsPadding: const EdgeInsets.only(bottom: 16, right: 12),

        title: Row(
          children: [
            const Icon(
              Icons.phone_android,
              color: AppThemeColor.secondaryColor,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "Contact: $number",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppThemeColor.secondaryColor,
                ),
              ),
            ),
          ],
        ),

        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("What would you like to do?", style: TextStyle(fontSize: 15)),
            const SizedBox(height: 10),
          ],
        ),

        actions: [
          TextButton.icon(
            onPressed: () async {
              final uri = Uri(scheme: 'tel', path: number);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
            },
            icon: const Icon(Icons.call, color: AppThemeColor.primaryColor),
            label: const Text(
              "Call",
              style: TextStyle(fontSize: 15, color: Colors.black),
            ),
          ),
          TextButton.icon(
            onPressed: () async {
              await launchWhatsApp(
                phone: number == "112" ? "7570000100" : number,
                message: "Welcome to helping hand!!",
              );
            },
            icon: const Icon(Icons.chat, color: AppThemeColor.primaryColor),
            label: const Text(
              "WhatsApp",
              style: TextStyle(fontSize: 15, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "QR Scanner",
          style: TextStyle(
            color: Colors.white,
            fontSize: 35,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppThemeColor.secondaryColor,
      ),
      body: Column(
        children: [
          if (!scanned)
            Expanded(
              flex: 3,
              child: Center(
                child: Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(21),
                        border: Border.all(
                          color: AppThemeColor.primaryColor,
                          width: 3,
                        ),
                      ),
                      height: 300,
                      width: double.infinity,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(21),
                        child: MobileScanner(
                          controller: controller,
                          onDetect: (result) {
                            final String? code = result.barcodes.first.rawValue;
                            if (code != null) {
                              _onScanned(code);
                            }
                          },
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.flashlight_on_outlined,
                              color: Colors.white,
                              size: 35,
                            ),
                            onPressed: () {
                              controller.toggleTorch();
                            },
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.flip_camera_android,
                              color: Colors.white,
                              size: 35,
                            ),
                            onPressed: () {
                              controller.switchCamera();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (parsedData.isNotEmpty)
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        color: AppThemeColor.backGroundColor,
                        shadowColor: Colors.teal.withOpacity(0.3),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: const [
                                  Icon(
                                    Icons.person,
                                    color: AppThemeColor.secondaryColor,
                                    size: 22,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "User Info",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: AppThemeColor.secondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...parsedData.entries.map(
                                (entry) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (![
                                      'Phone1',
                                      'Phone2',
                                      'Phone3',
                                    ].contains(entry.key))
                                      RichText(
                                        text: TextSpan(
                                          style: const TextStyle(
                                            fontSize: 15,
                                            color: Colors.black,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: "${entry.key}   :   ",
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            TextSpan(
                                              text: entry.value,
                                              style: const TextStyle(
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (![
                                      'Phone1',
                                      'Phone2',
                                      'Phone3',
                                    ].contains(entry.key))
                                      const Divider(height: 16, thickness: 0.4),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        color: AppThemeColor.backGroundColor,
                        shadowColor: Colors.teal.withOpacity(0.3),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Phone Numbers",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppThemeColor.secondaryColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...numbers.map(
                                (n) => Card(
                                  color: Colors.white,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),

                                  child: ListTile(
                                    leading: const Icon(
                                      Icons.phone,
                                      color: AppThemeColor.primaryColor,
                                    ),
                                    title: Text(n),
                                    trailing: Text(
                                      "Call",
                                      style: TextStyle(
                                        color: AppThemeColor.primaryColor,
                                      ),
                                    ),
                                    onTap: () => _showNumberDialog(n),
                                  ),
                                ),
                              ),
                              Card(
                                color: Colors.white,
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.phone,
                                    color: AppThemeColor.primaryColor,
                                  ),
                                  title: Text("112"),
                                  trailing: Text(
                                    "Call",
                                    style: TextStyle(
                                      color: AppThemeColor.primaryColor,
                                    ),
                                  ),
                                  onTap: () =>
                                      _showNumberDialog(112.toString()),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (scanned)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  scanned = false;
                                  numbers = [];
                                  parsedData.clear();
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppThemeColor.secondaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              child: const Text(
                                'Scan Again',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
