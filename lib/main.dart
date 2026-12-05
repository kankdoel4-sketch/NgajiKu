import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(NgajiKuApp());
}

class NgajiKuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NgajiKu',
      theme: ThemeData(primarySwatch: Colors.teal, fontFamily: 'Roboto'),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FlutterTts tts = FlutterTts();
  bool hafalanUnlocked = false;
  RewardedAd? _rewardedAd;
  bool _isAdReady = false;

  // ID IKLAN TEST - ganti nanti kalau sudah punya AdMob sendiri
  final String rewardAdId = 'ca-app-pub-3940256099942544/5224354917';

  @override
  void initState() {
    super.initState();
    tts.setLanguage('id-ID');
    tts.setSpeechRate(0.5);
    _loadRewardAd();
  }

  void _loadRewardAd() {
    RewardedAd.load(
      adUnitId: rewardAdId,
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isAdReady = true;
        },
        onAdFailedToLoad: (error) {
          _isAdReady = false;
        },
      ),
    );
  }

  void _showRewardAd() {
    if (!_isAdReady || _rewardedAd == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Iklan belum siap, coba lagi sebentar ya...')),
      );
      _loadRewardAd();
      return;
    }
    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _loadRewardAd();
      },
      onAdFailedToShowFullScreenContent: (ad, err) {
        ad.dispose();
        _loadRewardAd();
      },
    );
    _rewardedAd!.show(
      onUserEarnedReward: (ad, reward) {
        setState(() {
          hafalanUnlocked = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Yeay! Hafalan Terbuka! Selamat belajar 🎉')),
        );
      },
    );
    _rewardedAd = null;
    _isAdReady = false;
  }

  void _bukaHafalan() {
    if (hafalanUnlocked) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => HafalanPage(tts: tts)));
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Hafalan Terkunci 🔒'),
          content: Text('Tonton 1 iklan sampai habis untuk membuka semua Hafalan Surah. Gratis kok!'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text('Nanti')),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showRewardAd();
              },
              child: Text('Tonton Iklan 📺'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _speak(String text) async {
    await tts.stop();
    await tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('NgajiKu - Belajar Ngaji Anak'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.teal[50], borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  Text('Assalamualaikum! 👋', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Yuk belajar ngaji sambil bermain!', textAlign: TextAlign.center),
                  SizedBox(height: 12),
                  if (!hafalanUnlocked)
                    ElevatedButton.icon(
                      onPressed: _showRewardAd,
                      icon: Icon(Icons.play_circle_fill),
                      label: Text('Tonton Iklan - Buka Hafalan'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    ),
                  if (hafalanUnlocked)
                    Chip(label: Text('✅ Hafalan Sudah Terbuka'), backgroundColor: Colors.green[100]),
                ],
              ),
            ),
            SizedBox(height: 16),
            _menuCard('Huruf Hijaiyah', 'ا - ي - Belajar huruf + suara', '🅰️', Colors.teal, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => HijaiyahPage(tts: tts)));
            }),
            _menuCard('Harakat', 'Fathah, Kasrah, Dhommah', '🔤', Colors.purple, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => HarakatPage(tts: tts)));
            }),
            _menuCard('Doa Harian', 'Doa sebelum tidur, makan, dll', '🤲', Colors.blue, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => DoaPage(tts: tts)));
            }),
            _menuCard(
              hafalanUnlocked ? 'Hafalan Surah ✅ Terbuka' : 'Hafalan Surah 🔒 Terkunci - Tonton Iklan',
              'Al-Fatihah, Al-Ikhlas, An-Nas, dll',
              '📖',
              Colors.orange,
              _bukaHafalan,
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(String title, String subtitle, String emoji, Color color, VoidCallback onTap) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color, child: Text(emoji, style: TextStyle(fontSize: 20))),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// ============ HIJAIYAH ============
class HijaiyahPage extends StatelessWidget {
  final FlutterTts tts;
  HijaiyahPage({required this.tts});
  final List<Map<String, String>> huruf = [
    {'huruf': 'ا', 'nama': 'Alif'},
    {'huruf': 'ب', 'nama': 'Ba'},
    {'huruf': 'ت', 'nama': 'Ta'},
    {'huruf': 'ث', 'nama': 'Tsa'},
    {'huruf': 'ج', 'nama': 'Jim'},
    {'huruf': 'ح', 'nama': 'Ha'},
    {'huruf': 'خ', 'nama': 'Kho'},
    {'huruf': 'د', 'nama': 'Dal'},
    {'huruf': 'ذ', 'nama': 'Dzal'},
    {'huruf': 'ر', 'nama': 'Ro'},
    {'huruf': 'ز', 'nama': 'Zay'},
    {'huruf': 'س', 'nama': 'Sin'},
    {'huruf': 'ش', 'nama': 'Syin'},
    {'huruf': 'ص', 'nama': 'Shod'},
    {'huruf': 'ض', 'nama': 'Dhod'},
    {'huruf': 'ط', 'nama': 'Tho'},
    {'huruf': 'ظ', 'nama': 'Zho'},
    {'huruf': 'ع', 'nama': 'Ain'},
    {'huruf': 'غ', 'nama': 'Ghoin'},
    {'huruf': 'ف', 'nama': 'Fa'},
    {'huruf': 'ق', 'nama': 'Qof'},
    {'huruf': 'ك', 'nama': 'Kaf'},
    {'huruf': 'ل', 'nama': 'Lam'},
    {'huruf': 'م', 'nama': 'Mim'},
    {'huruf': 'ن', 'nama': 'Nun'},
    {'huruf': 'و', 'nama': 'Wau'},
    {'huruf': 'ه', 'nama': 'Ha'},
    {'huruf': 'ء', 'nama': 'Hamzah'},
    {'huruf': 'ي', 'nama': 'Ya'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Huruf Hijaiyah')),
      body: GridView.builder(
        padding: EdgeInsets.all(12),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 0.9, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemCount: huruf.length,
        itemBuilder: (_, i) {
          return InkWell(
            onTap: () async {
              await tts.stop();
              await tts.speak(huruf[i]['nama'].toString());
            },
            child: Card(
              color: Colors.teal[50],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(huruf[i]['huruf'].toString(), style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold)),
                  Text(huruf[i]['nama'].toString()),
                  Text('🔊 Tap untuk suara', style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ============ HARAKAT ============
class HarakatPage extends StatelessWidget {
  final FlutterTts tts;
  HarakatPage({required this.tts});
  final List<Map<String, String>> data = [
    {'tanda': 'َ', 'nama': 'Fathah - Bunyi A - Ba'},
    {'tanda': 'ِ', 'nama': 'Kasrah - Bunyi I - Bi'},
    {'tanda': 'ُ', 'nama': 'Dhommah - Bunyi U - Bu'},
    {'tanda': 'ً', 'nama': 'Fathah Panjang - Baa'},
    {'tanda': 'ٍ', 'nama': 'Kasrah Panjang - Bii'},
    {'tanda': 'ٌ', 'nama': 'Dhommah Panjang - Buu'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Belajar Harakat')),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: data.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            leading: CircleAvatar(child: Text(data[i]['tanda'].toString(), style: TextStyle(fontSize: 24))),
            title: Text(data[i]['nama'].toString()),
            trailing: Icon(Icons.volume_up),
            onTap: () async {
              await tts.stop();
              await tts.speak(data[i]['nama'].toString());
            },
          ),
        ),
      ),
    );
  }
}

// ============ HAFALAN - INI YANG TADI HILANG ============
class HafalanPage extends StatelessWidget {
  final FlutterTts tts;
  HafalanPage({required this.tts});
  final List<Map<String, String>> data = [
    {'nama': 'Al-Fatihah', 'arab': 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ', 'latin': 'Bismillahirrahmanirrahim, Alhamdulillahi rabbil alamin'},
    {'nama': 'Al-Ikhlas', 'arab': 'قُلْ هُوَ اللَّهُ أَحَدٌ', 'latin': 'Qul huwallahu ahad, Allahus shomad'},
    {'nama': 'An-Nas', 'arab': 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ', 'latin': 'Qul audzu bi rabbin naas'},
    {'nama': 'Al-Falaq', 'arab': 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ', 'latin': 'Qul audzu bi rabbil falaq'},
    {'nama': 'Al-Kautsar', 'arab': 'إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ', 'latin': 'Inna athoinaakal kautsar'},
    {'nama': 'An-Nasr', 'arab': 'إِذَا جَاءَ نَصْرُ اللَّهِ وَالْفَتْحُ', 'latin': 'Idza jaa a nasrullahi wal fath'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hafalan Surah')),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: data.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('${i + 1}')),
            title: Text(data[i]['nama'].toString(), style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(data[i]['latin'].toString()),
            trailing: Icon(Icons.volume_up, color: Colors.teal),
            onTap: () async {
              await tts.stop();
              await tts.speak(data[i]['latin'].toString());
            },
          ),
        ),
      ),
    );
  }
}

// ============ DOA - INI YANG TADI HILANG ============
class DoaPage extends StatelessWidget {
  final FlutterTts tts;
  DoaPage({required this.tts});
  final List<Map<String, String>> data = [
    {'nama': 'Doa Sebelum Tidur', 'latin': 'Bismika Allahumma ahya wa bismika amuut'},
    {'nama': 'Doa Bangun Tidur', 'latin': 'Alhamdulillahil ladzi ahyana bada ma amatana'},
    {'nama': 'Doa Sebelum Makan', 'latin': 'Allahumma barik lana fiima rozaqtana waqina adzaban naar'},
    {'nama': 'Doa Sesudah Makan', 'latin': 'Alhamdulillahil ladzi athamana wa saqona'},
    {'nama': 'Doa Masuk Kamar Mandi', 'latin': 'Allahumma inni audzubika minal khubutsi wal khobaaits'},
    {'nama': 'Doa Keluar Kamar Mandi', 'latin': 'Ghufronaka, Alhamdulillahil ladzi adzhaba anil adza'},
    {'nama': 'Doa Kedua Orang Tua', 'latin': 'Rabbighfirli waliwalidayya warhamhuma kama rabbayani shoghiro'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Doa Harian')),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: data.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            leading: CircleAvatar(backgroundColor: Colors.blue, child: Text('🤲')),
            title: Text(data[i]['nama'].toString(), style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(data[i]['latin'].toString()),
            trailing: Icon(Icons.volume_up, color: Colors.blue),
            onTap: () async {
              await tts.stop();
              await tts.speak(data[i]['latin'].toString());
            },
          ),
        ),
      ),
    );
  }
}
