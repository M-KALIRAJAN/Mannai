import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final double padding;
  final double radius;
  final Color color;
  final double? width;
  final double? height;

  const AppCard({
    super.key,
    required this.child,
    this.padding = 16,
    this.radius = 16,
    this.color = Colors.white,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        
      ),
      child: child,
    );
  }
}
