import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/lift_plan.dart';

class SideViewPainter extends CustomPainter {
  const SideViewPainter({required this.plan});

  final LiftPlan plan;

  @override
  void paint(Canvas canvas, Size size) {
    const sheetPadding = 28.0;
    const titleBlockWidth = 178.0;
    final sheetRect = Rect.fromLTWH(
      sheetPadding,
      sheetPadding,
      size.width - sheetPadding * 2,
      size.height - sheetPadding * 2,
    );
    final drawingRect = Rect.fromLTRB(
      sheetRect.left,
      sheetRect.top,
      sheetRect.right - titleBlockWidth,
      sheetRect.bottom,
    ).deflate(16);

    _drawGrid(canvas, drawingRect);
    _drawSheetBorder(canvas, sheetRect);
    _drawCoordinateMarkers(canvas, sheetRect);
    _drawTitleBlock(canvas, sheetRect);

    final groundY = drawingRect.top + drawingRect.height * 0.76;
    final baseCenter = Offset(
      drawingRect.left + drawingRect.width * 0.25,
      groundY - 22,
    );
    final boomTip = Offset(
      drawingRect.left + drawingRect.width * 0.68,
      drawingRect.top + drawingRect.height * 0.21,
    );
    final hook = Offset(boomTip.dx, groundY - 160);
    final loadRect = Rect.fromCenter(
      center: Offset(hook.dx, hook.dy + 74),
      width: 112,
      height: 56,
    );

    _drawTitle(canvas, 'Side View / Elevation View', drawingRect.topLeft);
    _drawGround(canvas, drawingRect, groundY);
    _drawBase(canvas, baseCenter);
    _drawBoom(canvas, baseCenter, boomTip);
    _drawHookAndLoad(canvas, boomTip, hook, loadRect);
    _drawDimensions(canvas, baseCenter, hook, groundY);
    _drawLabels(canvas, baseCenter, boomTip, hook, loadRect, groundY);
  }

  void _drawGrid(Canvas canvas, Rect rect) {
    final minor = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 0.7;
    final major = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 1;

    canvas.save();
    canvas.clipRect(rect);
    for (double x = rect.left; x <= rect.right; x += 24) {
      canvas.drawLine(Offset(x, rect.top), Offset(x, rect.bottom), minor);
    }
    for (double y = rect.top; y <= rect.bottom; y += 24) {
      canvas.drawLine(Offset(rect.left, y), Offset(rect.right, y), minor);
    }
    for (double x = rect.left; x <= rect.right; x += 120) {
      canvas.drawLine(Offset(x, rect.top), Offset(x, rect.bottom), major);
    }
    for (double y = rect.top; y <= rect.bottom; y += 120) {
      canvas.drawLine(Offset(rect.left, y), Offset(rect.right, y), major);
    }
    canvas.restore();
  }

  void _drawGround(Canvas canvas, Rect rect, double groundY) {
    final groundPaint = Paint()
      ..color = const Color(0xFF475569)
      ..strokeWidth = 3;
    canvas.drawLine(
      Offset(rect.left, groundY),
      Offset(rect.right, groundY),
      groundPaint,
    );
  }

  void _drawBase(Canvas canvas, Offset center) {
    final fill = Paint()..color = const Color(0xFFFACC15);
    final stroke = Paint()
      ..color = const Color(0xFF1E293B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final lower = Rect.fromCenter(center: center, width: 112, height: 44);
    final upper = Rect.fromCenter(
      center: center + const Offset(8, -38),
      width: 74,
      height: 42,
    );
    canvas.drawRect(lower, fill);
    canvas.drawRect(upper, fill);
    canvas.drawRect(lower, stroke);
    canvas.drawRect(upper, stroke);
    canvas.drawCircle(
      upper.center,
      8,
      Paint()..color = const Color(0xFF1E293B),
    );
  }

  void _drawBoom(Canvas canvas, Offset baseCenter, Offset boomTip) {
    final pivot = baseCenter + const Offset(8, -38);
    final boomPaint = Paint()
      ..color = const Color(0xFF334155)
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(pivot, boomTip, boomPaint);

    final thinPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2;
    canvas.drawLine(pivot, boomTip, thinPaint);
  }

  void _drawHookAndLoad(
    Canvas canvas,
    Offset boomTip,
    Offset hook,
    Rect loadRect,
  ) {
    final cablePaint = Paint()
      ..color = const Color(0xFF1E293B)
      ..strokeWidth = 2;
    canvas.drawLine(boomTip, hook, cablePaint);

    final hookBlock = Rect.fromCenter(center: hook, width: 30, height: 24);
    canvas.drawRect(hookBlock, Paint()..color = const Color(0xFF64748B));
    canvas.drawRect(
      hookBlock,
      Paint()
        ..color = const Color(0xFF1E293B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    canvas.drawLine(hook + const Offset(0, 12), loadRect.topCenter, cablePaint);
    canvas.drawRect(loadRect, Paint()..color = const Color(0xFF60A5FA));
    canvas.drawRect(
      loadRect,
      Paint()
        ..color = const Color(0xFF1D4ED8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  void _drawDimensions(
    Canvas canvas,
    Offset baseCenter,
    Offset hook,
    double groundY,
  ) {
    final dimensionPaint = Paint()
      ..color = const Color(0xFFDC2626)
      ..strokeWidth = 1.6;
    final radiusY = groundY + 34;
    _drawDimensionLine(
      canvas,
      Offset(baseCenter.dx, radiusY),
      Offset(hook.dx, radiusY),
    );
    canvas.drawLine(
      Offset(baseCenter.dx, groundY),
      Offset(baseCenter.dx, radiusY + 7),
      dimensionPaint,
    );
    canvas.drawLine(
      Offset(hook.dx, hook.dy),
      Offset(hook.dx, radiusY + 7),
      dimensionPaint,
    );

    final heightX = hook.dx + 90;
    _drawDimensionLine(
      canvas,
      Offset(heightX, hook.dy),
      Offset(heightX, groundY),
    );
    canvas.drawLine(
      Offset(heightX - 10, hook.dy),
      Offset(heightX + 10, hook.dy),
      dimensionPaint,
    );
    canvas.drawLine(
      Offset(heightX - 10, groundY),
      Offset(heightX + 10, groundY),
      dimensionPaint,
    );
  }

  void _drawLabels(
    Canvas canvas,
    Offset baseCenter,
    Offset boomTip,
    Offset hook,
    Rect loadRect,
    double groundY,
  ) {
    final boomLabel = Offset(
      (baseCenter.dx + boomTip.dx) / 2 - 52,
      (baseCenter.dy + boomTip.dy) / 2 - 44,
    );
    _drawLeaderLabel(
      canvas,
      'Boom length: ${plan.craneDetails.boomLengthMeters.toStringAsFixed(2)} m',
      Offset(
        (baseCenter.dx + boomTip.dx) / 2,
        (baseCenter.dy + boomTip.dy) / 2,
      ),
      boomLabel,
    );
    _drawLeaderLabel(
      canvas,
      'Hook block: ${plan.craneDetails.hookBlockWeightTons.toStringAsFixed(2)} t',
      hook,
      hook + const Offset(22, -12),
    );
    _drawLeaderLabel(
      canvas,
      'Load: ${plan.loadDetails.weightTons.toStringAsFixed(2)} t',
      loadRect.center,
      loadRect.bottomLeft + const Offset(-8, 28),
    );
    _drawText(
      canvas,
      'Working radius: ${plan.craneDetails.workingRadiusMeters.toStringAsFixed(2)} m',
      Offset((baseCenter.dx + hook.dx) / 2 - 74, groundY + 42),
      color: const Color(0xFFDC2626),
    );
    _drawRotatedText(
      canvas,
      'Vertical height',
      Offset(hook.dx + 104, (hook.dy + groundY) / 2 + 42),
    );
  }

  void _drawTitle(Canvas canvas, String text, Offset offset) {
    _drawText(canvas, text, offset, bold: true, fontSize: 18);
  }

  void _drawSheetBorder(Canvas canvas, Rect rect) {
    final outer = Paint()
      ..color = const Color(0xFF0F172A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final inner = Paint()
      ..color = const Color(0xFF475569)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRect(rect, outer);
    canvas.drawRect(rect.deflate(8), inner);
  }

  void _drawCoordinateMarkers(Canvas canvas, Rect rect) {
    const columns = ['A', 'B', 'C', 'D', 'E'];
    for (var i = 0; i < columns.length; i++) {
      final x = rect.left + rect.width * (i + 0.5) / columns.length;
      _drawText(canvas, columns[i], Offset(x - 4, rect.top + 9), fontSize: 10);
      _drawText(
        canvas,
        columns[i],
        Offset(x - 4, rect.bottom - 20),
        fontSize: 10,
      );
    }
    for (var i = 0; i < 4; i++) {
      final label = '${i + 1}';
      final y = rect.top + rect.height * (i + 0.5) / 4;
      _drawText(canvas, label, Offset(rect.left + 10, y - 7), fontSize: 10);
      _drawText(canvas, label, Offset(rect.right - 18, y - 7), fontSize: 10);
    }
  }

  void _drawTitleBlock(Canvas canvas, Rect sheetRect) {
    final block = Rect.fromLTWH(
      sheetRect.right - 178,
      sheetRect.top,
      178,
      sheetRect.height,
    );
    final stroke = Paint()
      ..color = const Color(0xFF0F172A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawRect(block, stroke);
    for (final y in [54.0, 108.0, 162.0, 216.0, block.height - 70]) {
      canvas.drawLine(
        Offset(block.left, block.top + y),
        Offset(block.right, block.top + y),
        stroke,
      );
    }
    _drawText(
      canvas,
      'CRANE LIFT STUDIO',
      block.topLeft + const Offset(10, 12),
      bold: true,
    );
    _drawText(
      canvas,
      'DRAWING',
      block.topLeft + const Offset(10, 66),
      fontSize: 10,
    );
    _drawText(
      canvas,
      'SIDE ELEVATION',
      block.topLeft + const Offset(10, 84),
      bold: true,
    );
    _drawText(
      canvas,
      'PROJECT',
      block.topLeft + const Offset(10, 120),
      fontSize: 10,
    );
    _drawText(
      canvas,
      plan.projectName,
      block.topLeft + const Offset(10, 138),
      bold: true,
    );
    _drawText(
      canvas,
      'CLIENT',
      block.topLeft + const Offset(10, 174),
      fontSize: 10,
    );
    _drawText(
      canvas,
      plan.clientName,
      block.topLeft + const Offset(10, 192),
      bold: true,
    );
    _drawText(
      canvas,
      'LOCATION',
      block.topLeft + const Offset(10, 228),
      fontSize: 10,
    );
    _drawText(
      canvas,
      plan.location,
      block.topLeft + const Offset(10, 246),
      bold: true,
    );
    _drawText(
      canvas,
      'SCALE: NTS',
      block.bottomLeft + const Offset(10, -52),
      fontSize: 11,
    );
    _drawText(
      canvas,
      'REV: MVP',
      block.bottomLeft + const Offset(10, -30),
      fontSize: 11,
    );
  }

  void _drawLeaderLabel(
    Canvas canvas,
    String text,
    Offset target,
    Offset label,
  ) {
    final paint = Paint()
      ..color = const Color(0xFF0F172A)
      ..strokeWidth = 1.2;
    final elbow = Offset(label.dx, target.dy);
    canvas.drawLine(target, elbow, paint);
    canvas.drawLine(elbow, label, paint);
    canvas.drawCircle(target, 3, paint);
    _drawText(canvas, text, label + const Offset(4, -8), bold: true);
  }

  void _drawDimensionLine(Canvas canvas, Offset start, Offset end) {
    final paint = Paint()
      ..color = const Color(0xFFDC2626)
      ..strokeWidth = 1.4;
    canvas.drawLine(start, end, paint);
    _drawArrowHead(canvas, end, start, const Color(0xFFDC2626));
    _drawArrowHead(canvas, start, end, const Color(0xFFDC2626));
  }

  void _drawArrowHead(Canvas canvas, Offset start, Offset end, Color color) {
    final angle = math.atan2(end.dy - start.dy, end.dx - start.dx);
    const size = 10.0;
    final path = Path()
      ..moveTo(end.dx, end.dy)
      ..lineTo(
        end.dx - size * math.cos(angle - math.pi / 6),
        end.dy - size * math.sin(angle - math.pi / 6),
      )
      ..lineTo(
        end.dx - size * math.cos(angle + math.pi / 6),
        end.dy - size * math.sin(angle + math.pi / 6),
      )
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset offset, {
    bool bold = false,
    double fontSize = 13,
    Color color = const Color(0xFF1E293B),
  }) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, offset);
  }

  void _drawRotatedText(Canvas canvas, String text, Offset offset) {
    canvas.save();
    canvas.translate(offset.dx, offset.dy);
    canvas.rotate(-math.pi / 2);
    _drawText(canvas, text, Offset.zero, color: const Color(0xFFDC2626));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant SideViewPainter oldDelegate) {
    return oldDelegate.plan != plan;
  }
}
