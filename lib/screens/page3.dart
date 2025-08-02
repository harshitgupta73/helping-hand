import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("सड़क सुरक्षा नियम",style: TextStyle(fontSize: 30,color: Colors.white),),
        backgroundColor: AppThemeColor.secondaryColor,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(12),
                border: Border.all(color: Colors.black,width: 2)
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('''🛣 रोड सेफ़्टी रूल्स पोस्टर (सड़क सुरक्षा नियम)

---

🚦 ट्रैफिक सिग्नल का पालन करें

🔴 रेड लाइट – रुकें
🟡 येलो लाइट – सावधान
🟢 ग्रीन लाइट – चलें

---

🧍‍♂ ज़ेब्रा क्रॉसिंग पर ही सड़क पार करें

👀 पहले बाएं, फिर दाएं, फिर दोबारा बाएं देखकर पार करें।

---

🪖 हेलमेट और सीट बेल्ट पहनें

🏍 बाइक पर हेलमेट जरूरी
🚗 कार में सीट बेल्ट हर यात्री को लगाना चाहिए।

---

🚫 तेज़ गाड़ी मत चलाओ

⚠ ओवरस्पीडिंग से एक्सीडेंट हो सकता है।

---

📵 मोबाइल का प्रयोग ड्राइविंग में न करें

📱 + 🚘 = ❌ दुर्घटना

---

🍷 नशे में ड्राइविंग मना है

🚫 शराब पीकर गाड़ी न चलाएं।

---

🧱 ओवरलोडिंग न करें

🙅‍♂ गाड़ी में क्षमता से ज़्यादा लोग या सामान न रखें।

---

🚗↔🚗 दूसरे वाहनों से दूरी बनाए रखें

💥 अचानक ब्रेक से टकराव हो सकता है।

---

🚧 रोड साइन का पालन करें

📍जैसे – No Entry, Speed Breaker, School Zone आदि।

---

🔇 हॉर्न का सही इस्तेमाल करें

🚨 ज़रूरत हो तभी बजाएं, साइलेंस ज़ोन में बिल्कुल नहीं।

---

👦🏻 बच्चों के लिए खास नियम

🚫 सड़क पर मत खेलो
👨‍👩‍👧 बड़ों के साथ ही सड़क पार करो
🚌 स्कूल बस से सावधानी से चढ़ो/उतरो

---

🚶 पैदल चलने वालों के लिए सुझाव

🛣 फुटपाथ का इस्तेमाल करें
🌃 रात को चमकदार कपड़े पहनें
⚠ अंधे मोड़ों पर सतर्क रहें

---

✅ हम सबका सहयोग = सुरक्षित सड़कें'''),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
