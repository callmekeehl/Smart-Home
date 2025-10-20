import 'package:flutter/material.dart';
import 'dart:math' as math;

class SemiCircularIndicator extends StatefulWidget {
  const SemiCircularIndicator({Key? key}) : super(key: key);

  @override
  State<SemiCircularIndicator> createState() => _SemiCircularIndicatorState();
}

class _SemiCircularIndicatorState extends State<SemiCircularIndicator> {
  double _progress = 0.75; // 75%

  void _increaseProgress() {
    setState(() {
      _progress += 0.05;
      if (_progress > 1.0) _progress = 1.0;
    });
  }

  void _decreaseProgress() {
    setState(() {
      _progress -= 0.05;
      if (_progress < 0.0) _progress = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1E1E1E),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Semi-circular progress indicator
            SizedBox(
              width: 300,
              height: 200,
              child: CustomPaint(
                painter: SemiCirclePainter(
                  progress: _progress,
                  progressColor: Colors.blue,
                  backgroundColor: Colors.grey[800]!,
                  strokeWidth: 20,
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 60),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Minus button
                        GestureDetector(
                          onTap: _decreaseProgress,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey[700],
                            ),
                            child: Icon(
                              Icons.remove,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),

                        SizedBox(width: 20),

                        // Percentage text
                        Text(
                          '${(_progress * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(width: 20),

                        // Plus button
                        GestureDetector(
                          onTap: _increaseProgress,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: Icon(
                              Icons.add,
                              color: Colors.black,
                              size: 30,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),

            // Slider alternative
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Slider(
                value: _progress,
                onChanged: (value) {
                  setState(() {
                    _progress = value;
                  });
                },
                activeColor: Colors.blue,
                inactiveColor: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter for semi-circular progress
class SemiCirclePainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;

  SemiCirclePainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
    this.strokeWidth = 15,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2 - strokeWidth / 2;

    // Background arc (grey)
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi, // Start at 180 degrees (left side)
      math.pi, // Sweep 180 degrees (semi-circle)
      false,
      backgroundPaint,
    );

    // Progress arc (blue)
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi, // Start at 180 degrees
      math.pi * progress, // Sweep based on progress
      false,
      progressPaint,
    );

    // Draw end circle indicator
    final endAngle = math.pi + (math.pi * progress);
    final endX = center.dx + radius * math.cos(endAngle);
    final endY = center.dy + radius * math.sin(endAngle);

    final circlePaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(endX, endY),
      strokeWidth / 2 + 2,
      circlePaint,
    );

    // Draw inner white circle for the indicator
    final innerCirclePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(endX, endY),
      strokeWidth / 2 - 4,
      innerCirclePaint,
    );
  }

  @override
  bool shouldRepaint(SemiCirclePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

// Reusable Widget Version
class SemiCircularProgressIndicator extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final double size;
  final double strokeWidth;
  final Color progressColor;
  final Color backgroundColor;
  final Widget? child;

  const SemiCircularProgressIndicator({
    Key? key,
    required this.progress,
    this.size = 200,
    this.strokeWidth = 15,
    this.progressColor = Colors.blue,
    this.backgroundColor = Colors.grey,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size / 2 + strokeWidth,
      child: CustomPaint(
        painter: SemiCirclePainter(
          progress: progress,
          progressColor: progressColor,
          backgroundColor: backgroundColor,
          strokeWidth: strokeWidth,
        ),
        child: child,
      ),
    );
  }
}