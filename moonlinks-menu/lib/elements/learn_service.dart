import 'package:flutter/material.dart';
import '../web/webview_screen.dart';

class LearnService extends StatelessWidget {
  final String text;
  final List<VideoLearn> videos;
  const LearnService({super.key, required this.text, required this.videos});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(80), topRight: Radius.circular(80)),
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.transparent],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )),
      child: Column(
        children: [
          Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 40),
              child: Text(
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center,
                  text)),
          Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(80),
                      topRight: Radius.circular(80))),
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 20,
                  runSpacing: 20,
                  children: videos))
        ],
      ),
    );
  }
}

class VideoLearn extends StatelessWidget {
  final String imagePath;
  final String destination;
  const VideoLearn(
      {super.key, required this.imagePath, required this.destination});
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 20),
        child: ElevatedButton(
          onPressed: () => openExternalUrl(context, destination),
          style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(0),
              shape: ContinuousRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                  side: BorderSide(color: Colors.white, width: 2)),
              backgroundColor: Colors.transparent),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(imagePath, fit: BoxFit.cover),
                  Positioned(
                      child: Image.asset(
                    'images/play.webp',
                    width: 80,
                  ))
                ],
              )),
        ));
  }
}
