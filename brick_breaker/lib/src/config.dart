import 'package:flutter/material.dart';

// Paleta cyber: del verde "matrix" al cian/violeta
const brickColors = [
  Color(0xff39ff14),
  Color(0xff00ff9c),
  Color(0xff00e5cc),
  Color(0xff00d4ff),
  Color(0xff00aaff),
  Color(0xff5d8aff),
  Color(0xff8a5dff),
  Color(0xffb14aff),
  Color(0xffd400ff),
  Color(0xffff00aa),
];

const gameWidth = 820.0;
const gameHeight = 1600.0;
const ballRadius = gameWidth * 0.022;
const batWidth = gameWidth * 0.2;
const batHeight = ballRadius * 3;
const batStep = gameWidth * 0.05;
const brickGutter = gameWidth * 0.015;
final brickWidth =
    (gameWidth - (brickGutter * (brickColors.length + 1))) / brickColors.length;
const brickHeight = gameHeight * 0.03;
const difficultyModifier = 1.03;
