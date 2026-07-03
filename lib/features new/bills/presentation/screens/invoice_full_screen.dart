import 'package:flutter/material.dart';

class InvoiceFullScreen extends StatefulWidget {
  const InvoiceFullScreen({super.key, required this.url});
  final String url;

  @override
  State<InvoiceFullScreen> createState() => _InvoiceFullScreenState();
}

class _InvoiceFullScreenState extends State<InvoiceFullScreen> {
  int turn = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: Colors.transparent)),
        backgroundColor: Colors.transparent,

        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            iconSize: 28,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.black.withValues(alpha: 0.4),
            ),
            onPressed: () {
              setState(() {
                turn += 1;
              });
            },
            icon: Icon(Icons.rotate_right_rounded, color: Colors.white),
          ),
        ],
      ),
      backgroundColor: Colors.black,
      body: Hero(
        tag: 'invoice',
        child: Center(
          child: InteractiveViewer(
            child: RotatedBox(
              quarterTurns: turn,
              child: Image.network(widget.url),
            ),
          ),
        ),
      ),
    );
  }
}
