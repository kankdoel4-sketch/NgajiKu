import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(NgajiKuApp());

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
  int _index = 0;
  final FlutterTts tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    tts.setLanguage("ar-SA");
    tts.setSpeechRate(0.45);
    tts.setPitch(1.0);
  }

  Future<void> speak(String text, {String lang = "ar-SA"}) async {
    await tts.setLanguage(lang);
    await tts.speak(text);
  }

  // DATA HIJAIYAH
  final List<Map<String,String>> hijaiyah = [
    {"arab":"ا","latin":"Alif","indo":"Alif"},
    {"arab":"ب","latin":"Ba","indo":"Ba"},
    {"arab":"ت","latin":"Ta","indo":"Ta"},
    {"arab":"ث","latin":"Tsa","indo":"Tsa"},
    {"arab":"ج","latin":"Jim","indo":"Jim"},
    {"arab":"ح","latin":"Ha","indo":"Ha"},
    {"arab":"خ","latin":"Kho","indo":"Kho"},
    {"arab":"د","latin":"Dal","indo":"Dal"},
    {"arab":"ذ","latin":"Dzal","indo":"Dzal"},
    {"arab":"ر","latin":"Ro","indo":"Ro"},
    {"arab":"ز","latin":"Za","indo":"Za"},
    {"arab":"س","latin":"Sin","indo":"Sin"},
    {"arab":"ش","latin":"Syin","indo":"Syin"},
    {"arab":"ص","latin":"Shod","indo":"Shod"},
    {"arab":"ض","latin":"Dhod","indo":"Dhod"},
    {"arab":"ط","latin":"Tho","indo":"Tho"},
    {"arab":"ظ","latin":"Zho","indo":"Zho"},
    {"arab":"ع","latin":"'Ain","indo":"Ain"},
    {"arab":"غ","latin":"Ghoin","indo":"Ghoin"},
    {"arab":"ف","latin":"Fa","indo":"Fa"},
    {"arab":"ق","latin":"Qof","indo":"Qof"},
    {"arab":"ك","latin":"Kaf","indo":"Kaf"},
    {"arab":"ل","latin":"Lam","indo":"Lam"},
    {"arab":"م","latin":"Mim","indo":"Mim"},
    {"arab":"ن","latin":"Nun","indo":"Nun"},
    {"arab":"و","latin":"Wau","indo":"Wau"},
    {"arab":"هـ","latin":"Ha","indo":"Ha"},
    {"arab":"ء","latin":"Hamzah","indo":"Hamzah"},
    {"arab":"ي","latin":"Ya","indo":"Ya"},
  ];

  final List<Map<String,String>> harakat = [
    {"arab":"بَ","latin":"Ba - Fathah","indo":"Bunyi A - Ba"},
    {"arab":"بِ","latin":"Bi - Kasrah","indo":"Bunyi I - Bi"},
    {"arab":"بُ","latin":"Bu - Dhommah","indo":"Bunyi U - Bu"},
    {"arab":"بًا","latin":"Ban - Tanwin Fathah","indo":"Bunyi An - Ban"},
    {"arab":"بٍ","latin":"Bin - Tanwin Kasrah","indo":"Bunyi In - Bin"},
    {"arab":"بٌ","latin":"Bun - Tanwin Dhommah","indo":"Bunyi Un - Bun"},
    {"arab":"بْ","latin":"B - Sukun","indo":"Mati / Sukun"},
    {"arab":"بّ","latin":"Bba - Tasydid","indo":"Ditekan / Dobel"},
    {"arab":"بَا","latin":"Baa - Mad","indo":"Panjang - Baa"},
    {"arab":"بِي","latin":"Bii - Mad","indo":"Panjang - Bii"},
    {"arab":"بُو","latin":"Buu - Mad","indo":"Panjang - Buu"},
  ];

  final List<Map<String,String>> doa = [
    {"judul":"Doa Sebelum Makan","arab":"بِسْمِ اللَّهِ وَعَلَى بَرَكَةِ اللَّهِ","latin":"Bismillaahi wa 'alaa barokatillaah","indo":"Dengan nama Allah dan atas berkah Allah"},
    {"judul":"Doa Sesudah Makan","arab":"الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِينَ","latin":"Alhamdulillaahilladzii ath'amanaa wa saqoonaa wa ja'alanaa muslimiin","indo":"Segala puji bagi Allah yang memberi kami makan dan minum dan menjadikan kami orang Islam"},
    {"judul":"Doa Sebelum Tidur","arab":"بِسْمِكَ اللَّهُمَّ أَحْيَا وَبِسْمِكَ أَمُوتُ","latin":"Bismika Allaahumma ahyaa wa bismika amuut","indo":"Dengan nama-Mu ya Allah aku hidup dan dengan nama-Mu aku mati"},
    {"judul":"Doa Bangun Tidur","arab":"الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ","latin":"Alhamdulillaahilladzii ahyaanaa ba'da maa amaatanaa wa ilaihin nusyuur","indo":"Segala puji bagi Allah yang menghidupkan kami setelah mematikan kami dan kepada-Nya kami kembali"},
    {"judul":"Doa Masuk Kamar Mandi","arab":"اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ","latin":"Allaahumma innii a'uudzu bika minal khubutsi wal khobaa-its","indo":"Ya Allah, aku berlindung kepada-Mu dari godaan setan laki-laki dan perempuan"},
    {"judul":"Doa Keluar Kamar Mandi","arab":"غُفْرَانَكَ الْحَمْدُ لِلَّهِ الَّذِي أَذْهَبَ عَنِّي الْأَذَى وَعَافَانِي","latin":"Ghufroonakal hamdulillaahilladzii adzhaba 'annil adzaa wa 'aafaanii","indo":"Aku mohon ampunan-Mu, segala puji bagi Allah yang menghilangkan kotoran dariku dan menyehatkanku"},
    {"judul":"Doa Masuk Rumah","arab":"بِسْمِ اللَّهِ وَلَجْنَا وَبِسْمِ اللَّهِ خَرَجْنَا وَعَلَى اللَّهِ رَبِّنَا تَوَكَّلْنَا","latin":"Bismillaahi walajnaa wa bismillaahi khorojnaa wa 'alallaahi robbinaa tawakkalnaa","indo":"Dengan nama Allah kami masuk dan dengan nama Allah kami keluar dan kepada Allah Tuhan kami kami bertawakal"},
    {"judul":"Doa Keluar Rumah","arab":"بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ","latin":"Bismillaahi tawakkaltu 'alallaah laa haula wa laa quwwata illaa billaah","indo":"Dengan nama Allah aku bertawakal kepada Allah, tiada daya dan kekuatan kecuali dengan Allah"},
    {"judul":"Doa Untuk Orang Tua","arab":"رَبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا","latin":"Robbirhamhumaa kamaa robbayaanii shoghiiroo","indo":"Ya Tuhanku, sayangilah kedua orang tuaku sebagaimana mereka menyayangiku di waktu kecil"},
    {"judul":"Doa Sebelum Belajar","arab":"رَبِّ زِدْنِي عِلْمًا وَارْزُقْنِي فَهْمًا","latin":"Robbi zidnii 'ilman warzuqnii fahman","indo":"Ya Tuhanku, tambahkanlah ilmuku dan berikanlah aku pemahaman"},
    {"judul":"Doa Sesudah Belajar","arab":"اللَّهُمَّ إِنِّي أَسْتَوْدِعُكَ مَا عَلَّمْتَنِيهِ فَارْدُدْهُ إِلَيَّ عِنْدَ حَاجَتِي إِلَيْهِ","latin":"Allaahumma innii astawdi'uka maa 'allamtaniihi fardudhu ilayya 'inda haajatii ilaih","indo":"Ya Allah, aku titipkan kepada-Mu apa yang telah Engkau ajarkan kepadaku, kembalikanlah kepadaku saat aku membutuhkannya"},
    {"judul":"Doa Naik Kendaraan","arab":"سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ","latin":"Subhaanalladzii sakhkhoro lanaa haadzaa wa maa kunnaa lahuu muqriniin","indo":"Maha Suci Allah yang telah menundukkan kendaraan ini untuk kami, padahal kami tidak mampu menguasainya"},
  ];

  final List<Map<String,String>> surah = [
    {"judul":"Al-Fatihah","arab":"بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ الرَّحْمَنِ الرَّحِيمِ مَالِكِ يَوْمِ الدِّينِ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ","latin":"Bismillaahirrohmaanirrohiim. Alhamdulillaahi robbil 'aalamiin. Arrohmaanirrohiim. Maaliki yawmiddiin. Iyyaaka na'budu wa iyyaaka nasta'iin. Ihdinash shiroothol mustaqiim. Shirootholladziina an'amta 'alaihim ghoiril maghdhuubi 'alaihim waladh dhoolliin.","indo":"Dengan nama Allah Yang Maha Pengasih lagi Maha Penyayang. Segala puji bagi Allah Tuhan semesta alam. Yang Maha Pengasih lagi Maha Penyayang. Pemilik hari pembalasan. Hanya kepada-Mu kami menyembah dan hanya kepada-Mu kami memohon pertolongan. Tunjukilah kami jalan yang lurus. Jalan orang-orang yang telah Engkau beri nikmat, bukan jalan orang yang dimurkai dan bukan jalan orang yang sesat."},
    {"judul":"Al-Ikhlas","arab":"قُلْ هُوَ اللَّهُ أَحَدٌ اللَّهُ الصَّمَدُ لَمْ يَلِدْ وَلَمْ يُولَدْ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ","latin":"Qul huwallaahu ahad. Allaahush shomad. Lam yalid wa lam yuulad. Wa lam yakul lahuu kufuwan ahad.","indo":"Katakanlah: Dialah Allah Yang Maha Esa. Allah tempat bergantung segala sesuatu. Dia tidak beranak dan tidak diperanakkan. Dan tidak ada seorang pun yang setara dengan-Nya."},
    {"judul":"Al-Falaq","arab":"قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ مِنْ شَرِّ مَا خَلَقَ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ","latin":"Qul a'uudzu birobbil falaq. Min syarri maa kholaq. Wa min syarri ghoosiqin idzaa waqob. Wa min syarrin naffaatsaati fil 'uqod. Wa min syarri haasidin idzaa hasad.","indo":"Katakanlah: Aku berlindung kepada Tuhan yang menguasai waktu subuh. Dari kejahatan makhluk-Nya. Dan dari kejahatan malam apabila telah gelap gulita. Dan dari kejahatan tukang sihir yang menghembus pada buhul-buhul. Dan dari kejahatan orang yang dengki apabila ia dengki."},
    {"judul":"An-Nas","arab":"قُلْ أَعُوذُ بِرَبِّ النَّاسِ مَلِكِ النَّاسِ إِلَهِ النَّاسِ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ مِنَ الْجِنَّةِ وَالنَّاسِ","latin":"Qul a'uudzu birobbin naas. Malikin naas. Ilaahin naas. Min syarril waswaasil khonnaas. Alladzii yuwaswisu fii shuduurin naas. Minal jinnati wan naas.","indo":"Katakanlah: Aku berlindung kepada Tuhan manusia. Raja manusia. Sembahan manusia. Dari kejahatan bisikan setan yang bersembunyi. Yang membisikkan kejahatan ke dalam dada manusia. Dari jin dan manusia."},
    {"judul":"Al-Kautsar","arab":"إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ فَصَلِّ لِرَبِّكَ وَانْحَرْ إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ","latin":"Innaa a'thoinaakal kautsar. Fasholli lirobbika wanhar. Inna syaani-aka huwal abtar.","indo":"Sesungguhnya Kami telah memberikan kepadamu nikmat yang banyak. Maka shalatlah karena Tuhanmu dan berkurbanlah. Sesungguhnya orang yang membencimu dialah yang terputus."},
    {"judul":"An-Nashr","arab":"إِذَا جَاءَ نَصْرُ اللَّهِ وَالْفَتْحُ وَرَأَيْتَ النَّاسَ يَدْخُلُونَ فِي دِينِ اللَّهِ أَفْوَاجًا فَسَبِّحْ بِحَمْدِ رَبِّكَ وَاسْتَغْفِرْهُ إِنَّهُ كَانَ تَوَّابًا","latin":"Idzaa jaa-a nashrullaahi wal fath. Wa ro-aitan naasa yadkhuluuna fii diinillaahi afwaajaa. Fasabbih bihamdi robbika wastaghfirh. Innahuu kaana tawwaabaa.","indo":"Apabila telah datang pertolongan Allah dan kemenangan. Dan kamu lihat manusia masuk agama Allah berbondong-bondong. Maka bertasbihlah dengan memuji Tuhanmu dan mohonlah ampun kepada-Nya. Sesungguhnya Dia Maha Penerima taubat."},
    {"judul":"Al-Kafirun","arab":"قُلْ يَا أَيُّهَا الْكَافِرُونَ لَا أَعْبُدُ مَا تَعْبُدُونَ وَلَا أَنْتُمْ عَابِدُونَ مَا أَعْبُدُ وَلَا أَنَا عَابِدٌ مَا عَبَدْتُمْ وَلَا أَنْتُمْ عَابِدُونَ مَا أَعْبُدُ لَكُمْ دِينُكُمْ وَلِيَ دِينِ","latin":"Qul yaa ayyuhal kaafiruun. Laa a'budu maa ta'buduun. Wa laa antum 'aabiduuna maa a'bud. Wa laa ana 'aabidum maa 'abadtum. Wa laa antum 'aabiduuna maa a'bud. Lakum diinukum wa liya diin.","indo":"Katakanlah: Wahai orang-orang kafir. Aku tidak menyembah apa yang kamu sembah. Dan kamu bukan penyembah Tuhan yang aku sembah. Dan aku tidak pernah menjadi penyembah apa yang kamu sembah. Dan kamu tidak pernah menjadi penyembah Tuhan yang aku sembah. Untukmu agamamu, dan untukku agamaku."},
    {"judul":"Al-'Ashr","arab":"وَالْعَصْرِ إِنَّ الْإِنْسَانَ لَفِي خُسْرٍ إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ","latin":"Wal 'ashr. Innal insaana lafii khusr. Illalladziina aamanuu wa 'amilush shoolihaati wa tawaashou bil haqqi wa tawaashou bish shobr.","indo":"Demi masa. Sesungguhnya manusia benar-benar dalam kerugian. Kecuali orang-orang yang beriman dan beramal saleh dan saling menasihati dalam kebenaran dan saling menasihati dalam kesabaran."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("NgajiKu - Belajar Ngaji Anak"), backgroundColor: Colors.teal, centerTitle: true),
      body: _index == 0 ? buildHijaiyah() : _index == 1 ? buildHarakat() : _index == 2 ? buildDoa() : buildSurah(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Hijaiyah"),
          BottomNavigationBarItem(icon: Icon(Icons.text_fields), label: "Harakat"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Doa"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Hafalan"),
        ],
      ),
    );
  }

  Widget buildHijaiyah() {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 0.9, crossAxisSpacing: 10, mainAxisSpacing: 10),
      itemCount: hijaiyah.length,
      itemBuilder: (c,i){
        var h = hijaiyah[i];
        return InkWell(
          onTap: ()=> speak(h["arab"]!),
          child: Card(color: Colors.teal[50], elevation: 3, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(h["arab"]!, style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.teal[900])),
              Text(h["latin"]!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Pencet untuk suara 🔊", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ]),
          ),
        );
      },
    );
  }

  Widget buildHarakat() {
    return ListView.builder(padding: EdgeInsets.all(12), itemCount: harakat.length, itemBuilder: (c,i){
      var h = harakat[i];
      return Card(child: ListTile(
        leading: CircleAvatar(backgroundColor: Colors.orange[100], child: Text(h["arab"]!, style: TextStyle(fontSize: 22, color: Colors.black))),
        title: Text(h["latin"]!, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Artinya: ${h["indo"]}"),
        trailing: IconButton(icon: Icon(Icons.volume_up, color: Colors.teal), onPressed: ()=> speak(h["arab"]!)),
      ));
    });
  }

  Widget buildDoa() {
    return ListView.builder(padding: EdgeInsets.all(12), itemCount: doa.length, itemBuilder: (c,i){
      var d = doa[i];
      return Card(elevation: 3, margin: EdgeInsets.only(bottom: 12), child: Padding(padding: EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(child: Text(d["judul"]!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal[800]))),
          IconButton(icon: Icon(Icons.volume_up, color: Colors.teal, size: 28), onPressed: ()=> speak(d["arab"]!)),
        ]),
        SizedBox(height: 8),
        Text(d["arab"]!, textAlign: TextAlign.right, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), textDirection: TextDirection.rtl),
        SizedBox(height: 8),
        Text("Latin: ${d["latin"]}", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey[700])),
        SizedBox(height: 6),
        Text("Artinya: ${d["indo"]}", style: TextStyle(fontSize: 14)),
      ])));
    });
  }

  Widget buildSurah() {
    return ListView.builder(padding: EdgeInsets.all(12), itemCount: surah.length, itemBuilder: (c,i){
      var s = surah[i];
      return Card(elevation: 3, margin: EdgeInsets.only(bottom: 12), child: Padding(padding: EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text("Surat ${s["judul"]}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal[800])),
          IconButton(icon: Icon(Icons.volume_up, color: Colors.teal, size: 28), onPressed: ()=> speak(s["arab"]!)),
        ]),
        SizedBox(height: 8),
        Text(s["arab"]!, textAlign: TextAlign.right, style: TextStyle(fontSize: 22, height: 1.8, fontWeight: FontWeight.bold), textDirection: TextDirection.rtl),
        SizedBox(height: 10),
        Text("Latin: ${s["latin"]}", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey[700])),
        SizedBox(height: 6),
        Text("Artinya: ${s["indo"]}", style: TextStyle(fontSize: 14)),
      ])));
    });
  }
}
