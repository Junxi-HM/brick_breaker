import 'package:brick_breaker/src/components/ball.dart';
import 'package:brick_breaker/src/components/bat.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../brick_breaker.dart';
import '../config.dart';

class Brick extends RectangleComponent
    with CollisionCallbacks, HasGameReference<BrickBreaker> {
  Brick({
    required super.position,
    required this.color,
    required this.row,
    this.maxHits = 1,
  }) : super(
         size: Vector2(brickWidth, brickHeight),
         anchor: Anchor.center,
         paint: Paint()
           ..color = color
           ..style = PaintingStyle.fill,
         children: [RectangleHitbox()],
       );

  final Color color;
  final int row;
  int maxHits;
  int hitsTaken = 0;

  int get pointsValue {
    if (row <= 2) return 3;
    if (row <= 4) return 2;
    return 1;
  }

  @override
  void render(Canvas canvas) {
    final rect = Offset.zero & size.toSize();

    // Color base (más oscuro si ya recibió un golpe)
    final baseColor = (hitsTaken > 0)
        ? Color.lerp(color, Colors.black, 0.55)!
        : color;

    canvas.drawRect(rect, Paint()..color = baseColor);

    // Brillo superior
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y * 0.3),
      Paint()..color = Colors.white,
    );

    // Líneas de "circuito" horizontales
    final tracePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 1.5;
    canvas.drawLine(
      Offset(size.x * 0.1, size.y * 0.5),
      Offset(size.x * 0.9, size.y * 0.5),
      tracePaint,
    );

    // Dos "pads" (puntitos negros tipo soldadura) a los lados
    final padPaint = Paint()..color = Colors.black;
    canvas.drawCircle(
      Offset(size.x * 0.15, size.y * 0.5),
      size.y * 0.12,
      padPaint,
    );
    canvas.drawCircle(
      Offset(size.x * 0.85, size.y * 0.5),
      size.y * 0.12,
      padPaint,
    );

    // Si está agrietado (glitch effect): líneas blancas atravesando
    if (hitsTaken > 0 && hitsTaken < maxHits) {
      final glitchPaint = Paint()
        ..color = Colors.white
        ..strokeWidth = 2;
      canvas.drawLine(
        Offset(0, size.y * 0.3),
        Offset(size.x, size.y * 0.35),
        glitchPaint,
      );
      canvas.drawLine(
        Offset(0, size.y * 0.7),
        Offset(size.x, size.y * 0.65),
        glitchPaint,
      );
      // Bloque rojo de "error"
      canvas.drawRect(
        Rect.fromLTWH(size.x * 0.4, size.y * 0.4, size.x * 0.2, size.y * 0.2),
        Paint()..color = const Color(0xffff003c),
      );
    }

    // Borde brillante
    canvas.drawRect(
      rect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    hitsTaken++;

    if (hitsTaken >= maxHits) {
      game.score.value += pointsValue;
      removeFromParent();

      if (game.world.children.query<Brick>().length == 1) {
        game.playState = PlayState.won;
        game.world.removeAll(game.world.children.query<Ball>());
        game.world.removeAll(game.world.children.query<Bat>());
      }
    }
  }
}
