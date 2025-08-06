import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../gen/fonts.gen.dart';
import '../../../../core/core.dart' show appColors, DimsExtension;

class CircleProfileProgress extends ConsumerWidget {
  final String
      imageUrl; // TODO: Change to work with provider for getting the profile data
  final double progress;
  final Size size = const Size(140, 140);

  final double strokeWidth;

  const CircleProfileProgress({
    Key? key,
    required this.imageUrl,
    required this.progress,
    this.strokeWidth = 4.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox.fromSize(
      size: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          SizedBox.expand(
            child: CustomPaint(
              painter: _CircleProgressBarPainter(
                progress: progress,
                strokeWidth: strokeWidth,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(strokeWidth * 2),
            child: ClipOval(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    alignment: Alignment.center,
                    color: Colors.grey[300],
                    child: Icon(Icons.person, size: size.shortestSide / 2),
                  );
                },
              ),
            ),
          ),
          Positioned.directional(
            bottom: -15,
            start: 50,
            textDirection: TextDirection.ltr,
            child: Container(
              width: 47.dx,
              height: 30.dy,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: LinearGradient(
                  colors: [
                    appColors.gradientLow,
                    appColors.gradientHigh,
                  ],
                ),
              ),
              child: Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 10,
                  fontFamily: FontFamily.generalSans,
                  fontWeight: FontWeight.w500,
                  color: appColors.white,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _CircleProgressBarPainter extends CustomPainter {
  final double progress;

  final double strokeWidth;

  _CircleProgressBarPainter({
    required this.progress,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final backgroundPaint = Paint()
      ..color = const Color(0xFFF1F5F9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, backgroundPaint);

    final rect = Rect.fromCircle(center: center, radius: radius);
    final gradientPaint = Paint()
      ..shader = SweepGradient(
        colors: [appColors.gradientLow, appColors.gradientHigh],
        startAngle: math.pi / 2,
        endAngle: 3 * math.pi / 2,
        tileMode: TileMode.clamp,
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi / 2,
      2 * math.pi * progress,
      false,
      gradientPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
