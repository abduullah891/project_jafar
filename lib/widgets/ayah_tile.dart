import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class AyahTile extends StatefulWidget {
  final int nomorAyat;
  final String arab;
  final String indo;
  final String audio;

  const AyahTile({super.key, required this.nomorAyat, required this.arab, required this.indo, required this.audio});

  @override
  State<AyahTile> createState() => _AyahTileState();
}

class _AyahTileState extends State<AyahTile> {
  final player = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(widget.arab, textAlign: TextAlign.right, style: TextStyle(fontSize: 24)),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(widget.indo, style: TextStyle(fontSize: 16)),
            ),
            IconButton(
              icon: Icon(Icons.play_arrow),
              onPressed: () => player.play(UrlSource(widget.audio)),
            )
          ],
        ),
      ),
    );
  }
}
