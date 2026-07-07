import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({
    super.key,
    required this.child,
    this.height,
    this.padding = 24,
    this.width,
  });
  final Widget child;
  final double? height;
  final double? width;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: Colors.white,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(color: Theme.of(context).colorScheme.secondary),
        ),

        child: Padding(padding: EdgeInsets.all(padding), child: child),
      ),
    );
  }
}
