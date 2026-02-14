import 'package:flutter/material.dart';

class ArrowClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path()
      ..lineTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();

    const double arrowWidth = 8;
    final double startPointX = (size.width - arrowWidth) / 2;
    double startPointY = size.height / 2 - arrowWidth / 2;
    path
      ..moveTo(startPointX, startPointY)
      ..lineTo(startPointX + arrowWidth / 2, startPointY - arrowWidth / 2)
      ..lineTo(startPointX + arrowWidth, startPointY)
      ..lineTo(startPointX + arrowWidth, startPointY + 1.0)
      ..lineTo(startPointX + arrowWidth / 2, startPointY - arrowWidth / 2 + 1.0)
      ..lineTo(startPointX, startPointY + 1.0)
      ..close();

    startPointY = size.height / 2 + arrowWidth / 2;
    path
      ..moveTo(startPointX + arrowWidth, startPointY)
      ..lineTo(startPointX + arrowWidth / 2, startPointY + arrowWidth / 2)
      ..lineTo(startPointX, startPointY)
      ..lineTo(startPointX, startPointY - 1.0)
      ..lineTo(startPointX + arrowWidth / 2, startPointY + arrowWidth / 2 - 1.0)
      ..lineTo(startPointX + arrowWidth, startPointY - 1.0)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
