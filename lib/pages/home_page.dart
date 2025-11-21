import 'package:flutter/material.dart';
import '../services/quran_service.dart';
import '../widgets/surah_item.dart';
import 'surah_detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final QuranService quran = QuranService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Al-Qur'an")),
      body: FutureBuilder<List<dynamic>>(
        future: quran.getSurah(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Data tidak tersedia'));
          }

          final surah = snapshot.data!;

          return ListView.builder(
            itemCount: surah.length,
            itemBuilder: (context, i) {
              final s = surah[i] as Map<String, dynamic>;

              return SurahItem(
                nomor: s['nomor'] as int,
                nama: s['namaLatin'] as String,
                arti: s['arti'] as String,
                type: s['tempatTurun'] as String,
                ayat: s['jumlahAyat'] as int,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SurahDetailPage(nomor: s['nomor'] as int),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
