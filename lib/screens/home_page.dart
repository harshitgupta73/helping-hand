import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:helping_hand/theme/app_theme.dart';
import 'package:shimmer/shimmer.dart';
import 'package:video_player/video_player.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late VideoPlayerController _controller;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/hh_vdo.mp4')
      ..initialize().then((_) {
        setState(() {}); // Refresh UI after initialization
        _controller.play(); // Auto-play
        _controller.setVolume(1.0); // Start muted
        _controller.setLooping(true); // Optional: Loop video
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // Clean up
    super.dispose();
  }

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
      _controller.setVolume(_isMuted ? 0.0 : 1.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Helping Hand",
          style: TextStyle(
            color: Colors.white,
            fontSize: 35,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppThemeColor.secondaryColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            CarouselSlider(
              options: CarouselOptions(
                height: 180.0,
                autoPlay: true,
                enlargeCenterPage: true,
              ),
              items:
                  [
                    'assets/img1.jpg',
                    'assets/img2.jpg',
                    'assets/img3.jpg',
                    'assets/img4.jpg',
                  ].map((i) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: MediaQuery.of(context).size.width,
                          margin: const EdgeInsets.symmetric(horizontal: 5.0),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(i, fit: BoxFit.cover),
                          ),
                        );
                      },
                    );
                  }).toList(),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
              height: 200,
              width: double.infinity,
              child: _controller.value.isInitialized
                  ? Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        AspectRatio(
                          aspectRatio: _controller.value.aspectRatio,
                          child: VideoPlayer(_controller),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: IconButton(
                            icon: Icon(
                              _isMuted ? Icons.volume_off : Icons.volume_up,
                              color: Colors.white,
                              size: 30,
                            ),
                            onPressed: _toggleMute,
                          ),
                        ),
                      ],
                    )
                  : SizedBox(
                      width: double.infinity,
                      height: 200.0,
                      child: Shimmer.fromColors(
                        baseColor: Colors.grey,
                        highlightColor: Colors.blueGrey,
                        child: Container(
                          color: Colors.grey[300],
                          width: double.infinity,
                          height: 200.0,
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('''कृपया इस वीडियो को पूरा देखें ।\n
नोट-- अगर आपके सामने रोड पर कोई दुर्घटना हो जाय तो सर्वप्रथम तो 112 नंबर फोन करके एम्बुलेंस बुला दें उसके बाद कृपया दुर्घटना ग्रस्त वाहन पर लगे हुए Helping hand safety QR को इस ऐप  पर दिए गये स्कैनर से स्कैन करे और दुर्घटना ग्रस्त व्यक्ति के बारे में जानकारी प्राप्त करके स्क्रीन पर दिखाई दे रहे तीनों मोबाइल नंबरों पर फोन करके उसके घरवालों को तत्काल सूचित कर दें। यह आपकी बहुत बड़ी समाज सेवा होगी।\n
साथ ही आप भी इस ऐप के माध्यम से अपने लिए Helping Hand Safety QR प्राप्त कर लें। जिससे आप हमेशा अपने लोगों के संपर्क में रहें।
धन्यवाद।\n''', style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal)),
            ),
          ],
        ),
      ),
    );
  }
}
