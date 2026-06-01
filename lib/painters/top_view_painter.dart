import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/lift_plan.dart';

class TopViewPainter extends CustomPainter {
  const TopViewPainter({required this.plan});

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

    final craneCenter = Offset(
      drawingRect.left + drawingRect.width * 0.28,
      drawingRect.top + drawingRect.height * 0.52,
    );
    final loadCenter = Offset(
      drawingRect.left + drawingRect.width * 0.72,
      drawingRect.top + drawingRect.height * 0.52,
    );
    final craneBody = Rect.fromCenter(
      center: craneCenter,
      width: 92,
      height: 54,
    );
    final loadRect = Rect.fromCenter(
      center: loadCenter,
      width: 118,
      height: 68,
    );
    final trailerRect = Rect.fromCenter(
      center: Offset(loadCenter.dx, loadCenter.dy + 96),
      width: 170,
      height: 48,
    );

    _drawTitle(canvas, 'Top View / Plan View', drawingRect.topLeft);
    _drawTrailer(canvas, trailerRect);
    _drawLoad(canvas, loadRect);
    _drawCrane(canvas, craneBody);
    _drawBoom(canvas, craneCenter, loadCenter);
    _drawDimensions(canvas, craneCenter, loadCenter, loadRect);
    _drawLabels(canvas, craneCenter, loadCenter, loadRect, trailerRect);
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

  void _drawCrane(Canvas canvas, Rect body) {
    final bodyPaint = Paint()..color = const Color(0xFFFACC15);
    final stroke = Paint()
      ..color = const Color(0xFF1E293B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final outriggerPaint = Paint()..color = const Color(0xFFFFE08A);

    canvas.drawRect(body, bodyPaint);
    canvas.drawRect(body, stroke);

    final left = Rect.fromCenter(
      center: Offset(body.left - 44, body.center.dy),
      width: 70,
      height: 14,
    );
    final right = Rect.fromCenter(
      center: Offset(body.right + 44, body.center.dy),
      width: 70,
      height: 14,
    );
    canvas.drawRect(left, outriggerPaint);
    canvas.drawRect(right, outriggerPaint);
    canvas.drawRect(left, stroke);
    canvas.drawRect(right, stroke);
    canvas.drawCircle(body.center, 8, Paint()..color = const Color(0xFF1E293B));
  }

  void _drawBoom(Canvas canvas, Offset start, Offset end) {
    final boomPaint = Paint()
      ..color = const Color(0xFF334155)
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(start, end, boomPaint);
    _drawArrowHead(canvas, start, end, const Color(0xFF334155));
  }

  void _drawLoad(Canvas canvas, Rect loadRect) {
    final fill = Paint()..color = const Color(0xFF60A5FA);
    final stroke = Paint()
      ..color = const Color(0xFF1D4ED8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(loadRect, fill);
    canvas.drawRect(loadRect, stroke);

    final stripePaint = Paint()
      ..color = const Color(0xFFDBEAFE)
      ..strokeWidth = 1.2;
    for (double x = loadRect.left + 16; x < loadRect.right; x += 18) {
      canvas.drawLine(
        Offset(x, loadRect.top),
        Offset(x, loadRect.bottom),
        stripePaint,
      );
    }
  }

  void _drawTrailer(Canvas canvas, Rect trailerRect) {
    final fill = Paint()..color = const Color(0xFF94A3B8);
    final stroke = Paint()
      ..color = const Color(0xFF475569)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(trailerRect, fill);
    canvas.drawRect(trailerRect, stroke);
    _drawText(
      canvas,
      'Truck / trailer',
      trailerRect.center + const Offset(-48, -7),
    );
  }

  void _drawDimensions(Canvas canvas, Offset start, Offset end, Rect loadRect) {
    final radiusStart = start + const Offset(0, 48);
    final radiusEnd = end + const Offset(0, 48);
    _drawDimensionLine(canvas, radiusStart, radiusEnd);
    _drawExtensionLine(canvas, start, radiusStart + const Offset(0, 8));
    _drawExtensionLine(canvas, end, radiusEnd + const Offset(0, 8));
    _drawText(
      canvas,
      'R ${plan.craneDetails.workingRadiusMeters.toStringAsFixed(2)} m',
      Offset((radiusStart.dx + radiusEnd.dx) / 2 - 34, radiusStart.dy + 8),
      color: const Color(0xFFDC2626),
      bold: true,
    );

    final loadDimY = loadRect.top - 22;
    _drawDimensionLine(
      canvas,
      Offset(loadRect.left, loadDimY),
      Offset(loadRect.right, loadDimY),
    );
    _drawText(
      canvas,
      '${plan.loadDetails.lengthMeters.toStringAsFixed(2)} m',
      Offset(loadRect.center.dx - 26, loadDimY - 18),
      color: const Color(0xFFDC2626),
    );
  }

  void _drawLabels(
    Canvas canvas,
    Offset craneCenter,
    Offset loadCenter,
    Rect loadRect,
    Rect trailerRect,
  ) {
    _drawLeaderLabel(
      canvas,
      plan.craneDetails.model,
      craneCenter,
      craneCenter + const Offset(-116, -84),
    );
    _drawLeaderLabel(
      canvas,
      plan.loadDetails.name,
      loadRect.center,
      loadRect.topRight + const Offset(24, -44),
    );
    _drawLeaderLabel(
      canvas,
      'Boom direction',
      Offset((craneCenter.dx + loadCenter.dx) / 2, craneCenter.dy),
      Offset((craneCenter.dx + loadCenter.dx) / 2 - 38, craneCenter.dy - 56),
    );
    _drawLeaderLabel(
      canvas,
      'Truck / trailer',
      trailerRect.center,
      trailerRect.bottomLeft + const Offset(-8, 28),
    );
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
      'TOP VIEW PLAN',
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

  void _drawExtensionLine(Canvas canvas, Offset start, Offset end) {
    canvas.drawLine(
      start,
      end,
      Paint()
        ..color = const Color(0xFFDC2626)
        ..strokeWidth = 1,
    );
  }

  void _drawDimensionLine(Canvas canvas, Offset start, Offset end) {
    final paint = Paint()
      ..color = const Color(0xFFDC2626)
      ..strokeWidth = 1.4;
    canvas.drawLine(start, end, paint);
    _drawArrowHead(canvas, end, start, const Color(0xFFDC2626), size: 10);
    _drawArrowHead(canvas, start, end, const Color(0xFFDC2626), size: 10);
  }

  void _drawArrowHead(
    Canvas canvas,
    Offset start,
    Offset end,
    Color color, {
    double size = 20,
  }) {
    final angle = math.atan2(end.dy - start.dy, end.dx - start.dx);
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

  void _drawTitle(Canvas canvas, String text, Offset offset) {
    _drawText(canvas, text, offset, bold: true, fontSize: 18);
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

  @override
  bool shouldRepaint(covariant TopViewPainter oldDelegate) {
    return oldDelegate.plan != plan;
  }
}
