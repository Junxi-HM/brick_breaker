import 'dart:async';
import 'dart:math' as math;
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../brick_breaker.dart';

class PlayArea extends RectangleComponent with HasGameReference<BrickBreaker> {
  PlayArea()
    : super(
        paint: Paint()..color = const Color(0xff050814),
        children: [RectangleHitbox()],
      );

  final List<Offset> _bits = [];
  final List<String> _bitValues = [];

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    size = Vector2(game.width, game.height);

    // Generar dígitos binarios aleatorios estáticos
    final rand = math.Random(3);
    for (int i = 0; i < 100; i++) {
      _bits.add(
        Offset(rand.nextDouble() * game.width, rand.nextDouble() * game.height),
      );
      _bitValues.add(rand.nextBool() ? '1' : '0');
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Fondo oscuro
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()..color = const Color(0xff050814),
    );

    // Cuadrícula tipo "matrix"
    final gridPaint = Paint()
      ..color = const Color(0xff39ff14)
      ..strokeWidth = 1;
    const gridStep = 50.0;
    for (double x = 0; x < size.x; x += gridStep) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.y), gridPaint);
    }
    for (double y = 0; y < size.y; y += gridStep) {
      canvas.drawLine(Offset(0, y), Offset(size.x, y), gridPaint);
    }

    // Dígitos binarios flotando
    for (int i = 0; i < _bits.length; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: _bitValues[i],
          style: const TextStyle(
            color: Color(0xaa39ff14),
            fontSize: 22,
            fontFamily: 'monospace',
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, _bits[i]);
    }
  }
}
