import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

import '../brick_breaker.dart';

class Bat extends PositionComponent
    with DragCallbacks, HasGameReference<BrickBreaker> {
  Bat({
    required this.cornerRadius,
    required super.position,
    required super.size,
  }) : super(anchor: Anchor.center, children: [RectangleHitbox()]);

  final Radius cornerRadius;

  final _bodyPaint = Paint()..color = const Color(0xff1a1a2e);
  final _pinPaint = Paint()..color = const Color(0xffffd700);
  final _corePaint = Paint()..color = const Color(0xff39ff14);
  final _coreInnerPaint = Paint()..color = const Color(0xffaaffaa);
  final _borderPaint = Paint()
    ..color = const Color(0xff39ff14)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5;

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final w = size.x;
    final h = size.y;

    // Patitas doradas (arriba y abajo)
    const pinCount = 8;
    final pinWidth = w / (pinCount * 2);
    for (int i = 0; i < pinCount; i++) {
      final x = pinWidth + i * (pinWidth * 2);
      // patitas arriba
      canvas.drawRect(
        Rect.fromLTWH(x, -h * 0.15, pinWidth, h * 0.2),
        _pinPaint,
      );
      // patitas abajo
      canvas.drawRect(Rect.fromLTWH(x, h * 0.95, pinWidth, h * 0.2), _pinPaint);
    }

    // Cuerpo del chip (oscuro)
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size.toSize(), cornerRadius),
      _bodyPaint,
    );

    // Borde verde neón
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size.toSize(), cornerRadius),
      _borderPaint,
    );

    // Círculo central (el "núcleo" del chip)
    canvas.drawCircle(Offset(w / 2, h / 2), h * 0.3, _corePaint);
    canvas.drawCircle(Offset(w / 2, h / 2), h * 0.15, _coreInnerPaint);

    // Marca de orientación (puntito en esquina, típico de los chips)
    canvas.drawCircle(
      Offset(w * 0.1, h * 0.5),
      h * 0.08,
      Paint()..color = const Color(0xff666666),
    );
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    super.onDragUpdate(event);
    position.x = (position.x + event.localDelta.x).clamp(0, game.width);
  }

  void moveBy(double dx) {
    add(
      MoveToEffect(
        Vector2((position.x + dx).clamp(0, game.width), position.y),
        EffectController(duration: 0.1),
      ),
    );
  }
}
