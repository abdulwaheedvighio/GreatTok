// import 'dart:ui';
//
// import 'package:flutter/material.dart';
//
// class TopNotchShape extends NotchedShape {
//   @override
//   Path getOuterPath(Rect host, Rect? guest) {
//     if (guest == null) {
//       return Path()..addRect(host);
//     }
//
//     final double notchRadius = guest.width / 1.2;
//     const double s1 = 15;
//     const double s2 = 1;
//
//     final double notchCenter = guest.center.dx;
//
//     final Path path = Path();
//     path.moveTo(host.left, host.top);
//
//     // Left side till notch
//     path.lineTo(notchCenter - notchRadius - s1, host.top);
//
//     // Curve upward around button
//     path.quadraticBezierTo(
//       notchCenter - notchRadius,
//       host.top,
//       notchCenter - notchRadius + s2,
//       host.top - 15,
//     );
//
//     path.arcToPoint(
//       Offset(notchCenter + notchRadius - s2, host.top - 15),
//       radius: Radius.circular(notchRadius + 15),
//       clockwise: false,
//     );
//
//     path.quadraticBezierTo(
//       notchCenter + notchRadius,
//       host.top,
//       notchCenter + notchRadius + s1,
//       host.top,
//     );
//
//     // Right side
//     path.lineTo(host.right, host.top);
//     path.lineTo(host.right, host.bottom);
//     path.lineTo(host.left, host.bottom);
//     path.close();
//
//     return path;
//   }
// }
