import 'package:flutter/material.dart';

class MyPracsIntro extends StatefulWidget {
  const MyPracsIntro({super.key});

  @override
  State<MyPracsIntro> createState() => _MyPracsIntroState();
}

class _MyPracsIntroState extends State<MyPracsIntro> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Text('Top'),
          Expanded(child: Container(color: Colors.red)),
          Flexible(flex: 1,child: Container(color: Colors.blue, width: 50,height: 50,)),
          // Text('Bottom'),
        ],
      ),
    );
    ;
  }
}
