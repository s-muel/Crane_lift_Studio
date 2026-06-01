import 'package:flutter/material.dart';

import '../models/lift_plan.dart';
import '../painters/side_view_painter.dart';

class SideViewCanvas extends StatelessWidget {
  const SideViewCanvas({super.key, required this.plan});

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
          painter: SideViewPainter(plan: plan),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}
