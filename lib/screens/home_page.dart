import 'package:flutter/material.dart';
import 'package:helping_hand/screens/web_page.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MobileScannerController _controller = MobileScannerController();
  bool _scanned = false;
  bool isTorch=false;

  @override
  void initState() {
    super.initState();
    _controller.start(); // ✅ Make sure controller is initialized
  }

  @override
  void dispose() {
    _controller.dispose(); // ✅ Clean up
    super.dispose();
  }

  void _handleScan(String code) async {
    if (_scanned) return;
    setState(() => _scanned = true);

    if (Uri.tryParse(code)?.hasAbsolutePath ?? false) {
      if (await canLaunchUrl(Uri.parse(code))) {
        await launchUrl(Uri.parse(code), mode: LaunchMode.externalApplication);
      } else {
        _showDialog("Invalid URL: $code");
      }
    } else {
      print("Scanned: $code");
      final fullUrl = '$code';
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => WebPage(url: fullUrl)),
      );
    }

    // Reset after 5 seconds to scan again
    Future.delayed(const Duration(seconds: 5), () {
      setState(() => _scanned = false);
    });
  }

  void _showDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Scan Result"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Helping Hand"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Scan a QR",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue, width: 5),
                      ),
                      child: MobileScanner(
                        controller: _controller,
                        onDetect: (capture) {
                          final barcode = capture.barcodes.first;
                          final String? raw = barcode.rawValue;
                          if (raw != null) {
                            _handleScan(raw);
                          }
                        },
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        margin: const EdgeInsets.only(right: 10, top: 16),
                        child: GestureDetector(onTap :(){
                          setState(() {
                            isTorch = !isTorch;
                          });
                          _controller.toggleTorch();
                        },child: Icon(isTorch ? Icons.flashlight_on_rounded : Icons.flashlight_off_rounded,color: Colors.white,size: 40,)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
