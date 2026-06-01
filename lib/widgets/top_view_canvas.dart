import 'package:flutter/material.dart';

import '../models/lift_plan.dart';
import '../painters/top_view_painter.dart';

class TopViewCanvas extends StatelessWidget {
  const TopViewCanvas({super.key, required this.plan});

  final LiftPlan plan;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFCBD5E1)),
        ),
        child: CustomPaint(
          painter: TopViewPainter(plan: plan),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}
