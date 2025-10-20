import 'package:flutter/material.dart';
import 'package:smart_home/constants/colors.dart';

class PercentageIndicator extends StatefulWidget {
  const PercentageIndicator({super.key});

  @override
  State<PercentageIndicator> createState() => _PercentageIndicatorState();
}

class _PercentageIndicatorState extends State<PercentageIndicator> {
  double _progress = 0.0; // from 0.0 to 1.0 (0% to 100%)

  void _increaseProgress() {
    setState(() {
      _progress += 0.05; // +5%
      if (_progress > 1.0) _progress = 1.0; // cap at 100%
    });
  }

  void _decreaseProgress() {
    setState(() {
      _progress -= 0.05; // -5%
      if (_progress < 0.0) _progress = 0.0; // cap at 0%
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Progress Indicator")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Circular progress indicator
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 150,
                  width: 150,
                  child: CircularProgressIndicator(
                    value: _progress, // 0.0 - 1.0
                    strokeWidth: 12,
                    backgroundColor: greyColor,
                    valueColor: const AlwaysStoppedAnimation<Color>(purpleColor),
                  ),
                ),
                Text(
                  "${(_progress * 100).toInt()}%", // display the percentage
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: purpleColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decreaseProgress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: const Text(
                    "- 5%",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _increaseProgress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purpleColor,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: const Text(
                    "+ 5%",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}