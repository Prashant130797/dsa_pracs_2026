import 'package:flutter/material.dart';

class InstrinctWid extends StatefulWidget {
  const InstrinctWid({super.key});

  @override
  State<InstrinctWid> createState() => _InstrinctWidState();
}

class _InstrinctWidState extends State<InstrinctWid> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: IntrinsicWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text("Short"),
              Text("Very very long text"),
              Wrap(
                spacing: 9,

                children: [
                  Chip(label: Text("Flutter")),
                  Chip(label: Text("Dart")),
                ],
              ),
              FittedBox(
                child: Text(
                  "Very very long text tyft fytb ftyb f tff t tftty fy ytfyf y ff ty fytyyfy",
                ),
              ),
              FractionallySizedBox(
                widthFactor: 0.5,
                child: Container(height: 50, color: Colors.green),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 100, minWidth: 200),
                child: Container(color: Colors.black),
              ),
              SizedOverflowBox(
                size: Size(0, 50),
                child: Text("Overflowing Text"),
              ),
              AbsorbPointer(
                absorbing: false,
                child: ElevatedButton(
                  onPressed: () {
                    print("Clicked");
                  },
                  child: Text("Pay"),
                ),
              ),
              Row(
                children: [
                  Flexible(
                    flex: 5,
                    // fit: FlexFit.loose,
                    child: Text("Short text", overflow: TextOverflow.ellipsis),
                  ),
                  Icon(Icons.star),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
