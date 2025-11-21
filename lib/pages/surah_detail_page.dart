import 'package:flutter/material.dart';
import '../services/quran_service.dart';
import '../widgets/ayah_tile.dart';

class SurahDetailPage extends StatefulWidget {
  final int nomor;
  const SurahDetailPage({super.key, required this.nomor});

  @override
  State<SurahDetailPage> createState() => _SurahDetailPageState();
}

class _SurahDetailPageState extends State<SurahDetailPage> {
  QuranService quran = QuranService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Surah ${widget.nomor}")),
      body: FutureBuilder<Map<String, dynamic>>(
        future: quran.getSurahDetail(widget.nomor),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Data tidak tersedia'));
          }

          final data = snapshot.data!;
          final ayat = data['ayat'] as List<dynamic>;

          return ListView.builder(
            itemCount: ayat.length,
            itemBuilder: (context, i) {
              final a = ayat[i] as Map<String, dynamic>;
              final audioMap = a['audio'] as Map<String, dynamic>;

              return AyahTile(
                nomorAyat: a['nomorAyat'] as int,
                arab: a['teksArab'] as String,
                indo: a['teksIndonesia'] as String,
                audio: audioMap['01'] as String,
              );
            },
          );
        },
      ),
    );
  }
}
