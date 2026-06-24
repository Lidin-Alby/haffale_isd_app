import 'package:flutter/material.dart';
import 'dart:ui';

class DashedWidget extends StatelessWidget {
  final Widget? child;
  final double strokeWidth;
  final Color color;
  final List<double> dashPattern;
  final double borderRadius;
  final Axis direction; // Used only when functioning as a Divider
  final double? length; // Used only when functioning as a Divider

  const DashedWidget({
    super.key,
    this.child,
    this.strokeWidth = 1.0,
    this.color = Colors.grey,
    this.dashPattern = const [6, 4],
    this.borderRadius = 0.0,
    this.direction = Axis.horizontal,
    this.length,
  });

  @override
  Widget build(BuildContext context) {
    // Scenario 1: Functioning as a Divider (No child provided)
    if (child == null) {
      return CustomPaint(
        size:
            direction == Axis.horizontal
                ? Size(length ?? double.infinity, strokeWidth)
                : Size(strokeWidth, length ?? double.infinity),
        painter: _DashedPainter(
          strokeWidth: strokeWidth,
          color: color,
          dashPattern: dashPattern,
          borderRadius: 0,
          isDivider: true,
          direction: direction,
        ),
      );
    }

    // Scenario 2: Functioning as a Container Border (Child provided)
    return CustomPaint(
      painter: _DashedPainter(
        strokeWidth: strokeWidth,
        color: color,
        dashPattern: dashPattern,
        borderRadius: borderRadius,
        isDivider: false,
        direction: direction,
      ),
      child: child,
    );
  }
}

class _DashedPainter extends CustomPainter {
  final double strokeWidth;
  final Color color;
  final List<double> dashPattern;
  final double borderRadius;
  final bool isDivider;
  final Axis direction;

  _DashedPainter({
    required this.strokeWidth,
    required this.color,
    required this.dashPattern,
    required this.borderRadius,
    required this.isDivider,
    required this.direction,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = strokeWidth
          ..style = PaintingStyle.stroke;

    final Path path = Path();

    if (isDivider) {
      // Draw a single line for the divider
      if (direction == Axis.horizontal) {
        path.moveTo(0, size.height / 2);
        path.lineTo(size.width, size.height / 2);
      } else {
        path.moveTo(size.width / 2, 0);
        path.lineTo(size.width / 2, size.height);
      }
    } else {
      // Draw a full box outline for the container
      if (borderRadius > 0) {
        path.addRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(0, 0, size.width, size.height),
            Radius.circular(borderRadius),
          ),
        );
      } else {
        path.addRect(Rect.fromLTWH(0, 0, size.width, size.height));
      }
    }

    final Path dashedPath = _dashPath(path, dashPattern);
    canvas.drawPath(dashedPath, paint);
  }

  Path _dashPath(Path source, List<double> pattern) {
    final Path dest = Path();
    for (final PathMetric metric in source.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        final double len = pattern[draw ? 0 : 1];
        if (draw) {
          dest.addPath(
            metric.extractPath(distance, distance + len),
            Offset.zero,
          );
        }
        distance += len;
        draw = !draw;
      }
    }
    return dest;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
