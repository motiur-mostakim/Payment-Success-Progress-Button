import 'dart:async';

import 'package:flutter/material.dart';

class DemoButtons extends StatefulWidget {
  const DemoButtons({super.key});
  @override
  State<DemoButtons> createState() => _DemoButtonsState();
}

class _DemoButtonsState extends State<DemoButtons> {
  double progress = 0.0;
  Timer? timer;

  void startHolding() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(milliseconds: 30), (t) {
      setState(() {
        progress += 0.02;
        if (progress >= 1.0) {
          progress = 1.0;
          timer?.cancel();
        }
      });
    });
  }

  void stopHolding() {
    timer?.cancel();
    if (progress < 1.0) {
      setState(() {
        progress = 0.0;
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CircularRingButton(
      size: 110,
      ringWidth: 7,
      progress: progress,
      onHoldStart: startHolding,
      onHoldEnd: stopHolding,
      label: 'Send',
      child: const Icon(Icons.send, size: 40),
    );
  }
}

class CircularRingButton extends StatelessWidget {
  final double size;
  final double ringWidth;
  final double progress;
  final Widget child;
  final VoidCallback? onHoldStart;
  final VoidCallback? onHoldEnd;
  final String? label;
  final Duration animationDuration;
  final Color ringColor;
  final Color ringBackgroundColor;
  final Color innerBgColor;

  const CircularRingButton({
    super.key,
    required this.size,
    this.ringWidth = 6.0,
    required this.progress,
    required this.child,
    this.onHoldStart,
    this.onHoldEnd,
    this.label,
    this.animationDuration = const Duration(milliseconds: 300),
    this.ringColor = Colors.blue,
    this.ringBackgroundColor = const Color(0xFFE6E6E6),
    this.innerBgColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final double innerDiameter = size - ringWidth * 2;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onLongPressStart: (_) {
            if (onHoldStart != null) onHoldStart!();
          },
          onLongPressEnd: (_) {
            if (onHoldEnd != null) onHoldEnd!();
          },
          child: SizedBox(
            width: size,
            height: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: size,
                  height: size,
                  child: CircularProgressIndicator(
                    value: 1.0,
                    strokeWidth: ringWidth,
                    valueColor:
                    AlwaysStoppedAnimation<Color>(ringBackgroundColor),
                  ),
                ),
                TweenAnimationBuilder<double>(
                  tween:
                  Tween<double>(begin: 0.0, end: progress.clamp(0.0, 1.0)),
                  duration: animationDuration,
                  builder: (context, animatedValue, _) {
                    return SizedBox(
                      width: size,
                      height: size,
                      child: CircularProgressIndicator(
                        value: animatedValue,
                        strokeWidth: ringWidth,
                        valueColor: AlwaysStoppedAnimation<Color>(ringColor),
                        backgroundColor: Colors.transparent,
                      ),
                    );
                  },
                ),
                Container(
                  width: innerDiameter,
                  height: innerDiameter,
                  decoration: BoxDecoration(
                    color: innerBgColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  alignment: Alignment.center,
                  child: child,
                ),
              ],
            ),
          ),
        ),

        if (label != null) ...[
          const SizedBox(height: 10),
          Text(
            label!,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ],
    );
  }
}