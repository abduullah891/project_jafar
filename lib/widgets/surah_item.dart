import 'package:flutter/material.dart';

class SurahItem extends StatelessWidget {
  final int nomor;
  final String nama;
  final String arti;
  final String type;
  final int ayat;
  final VoidCallback onTap;

  const SurahItem({
    super.key,
    required this.nomor,
    required this.nama,
    required this.arti,
    required this.type,
    required this.ayat,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(child: Text("$nomor")),
      title: Text(nama),
      subtitle: Text("$arti • $type • $ayat ayat"),
    );
  }
}
