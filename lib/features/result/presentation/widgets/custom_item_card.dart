// // import 'package:flutter/material.dart';
// // import 'package:flutter/material.dart';
// // import 'dart:ui' as ui;

// // class TicketPainter extends CustomPainter {
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     double radius = 16;
// //     double cutoutRadius = 12;

// //     Paint paint = Paint()
// //       ..color = Colors.white
// //       ..style = PaintingStyle.fill
// //       ..strokeWidth = 1;

// //     Path path = Path();

// //     // 🔹 Start top-left rounded corner
// //     path.moveTo(0, radius);
// //     path.quadraticBezierTo(0, 0, radius, 0);
// //     path.lineTo(size.width - radius, 0);
// //     path.quadraticBezierTo(size.width, 0, size.width, radius);

// //     // 🔹 Right cutout
// //     path.lineTo(size.width, size.height / 2 - cutoutRadius);
// //     path.arcToPoint(
// //       Offset(size.width, size.height / 2 + cutoutRadius),
// //       radius: Radius.circular(cutoutRadius),
// //       clockwise: false,
// //     );

// //     // 🔹 Bottom-right corner
// //     path.lineTo(size.width, size.height - radius);
// //     path.quadraticBezierTo(size.width, size.height, size.width - radius, size.height);
// //     path.lineTo(radius, size.height);
// //     path.quadraticBezierTo(0, size.height, 0, size.height - radius);

// //     // 🔹 Left cutout
// //     path.lineTo(0, size.height / 2 + cutoutRadius);
// //     path.arcToPoint(
// //       Offset(0, size.height / 2 - cutoutRadius),
// //       radius: Radius.circular(cutoutRadius),
// //       clockwise: false,
// //     );

// //     path.lineTo(0, radius);
// //     path.close();

// //     // 🔹 Draw ticket background
// //     canvas.drawPath(path, paint);

// //     // 🔹 Draw dashed divider line
// //     Paint dashPaint = Paint()
// //       ..color = Colors.grey.shade400
// //       ..strokeWidth = 1
// //       ..style = PaintingStyle.stroke;

// //     double dashWidth = 6, dashSpace = 4;
// //     double startX = 0;
// //     double y = size.height - 50; // divider position from bottom

// //     while (startX < size.width) {
// //       canvas.drawLine(Offset(startX, y), Offset(startX + dashWidth, y), dashPaint);
// //       startX += dashWidth + dashSpace;
// //     }

// //     // 🔹 Small semi-circles at divider edges
// //     Paint circlePaint = Paint()..color = Colors.grey.shade300;
// //     canvas.drawCircle(Offset(0, y), 8, circlePaint);
// //     canvas.drawCircle(Offset(size.width, y), 8, circlePaint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// // }

// // class CustomItemCard extends StatelessWidget {
// //   const CustomItemCard({super.key, required this.child});
// //   final Widget child;
// //   @override
// //   Widget build(BuildContext context) {
// //     return CustomPaint(
// //       painter: TicketPainter(),
// //       child: Container(
// //         margin: const EdgeInsets.all(16),
// //         padding: const EdgeInsets.all(16),
// //         decoration: BoxDecoration(
// //           color: Colors.white,
// //           boxShadow: [
// //             BoxShadow(
// //               blurRadius: 6,
// //               spreadRadius: 2,
// //               color: Colors.black12,
// //               offset: Offset(0, 3),
// //             ),
// //           ],
// //         ),
// //         child: child,
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';

// class TicketPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.fill;

//     final shadowPaint = Paint()
//       ..color = Colors.black.withOpacity(0.1)
//       ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);

//     final path = Path();
//     final shadowPath = Path();

//     const double radius = 8.0;
//     const double notchRadius = 15.0;
//     const double notchPosition = 0.6; // Position of notches (60% down)

//     // Create the ticket shape with notches
//     final notchY = size.height * notchPosition;

//     // Start from top-left corner
//     path.moveTo(radius, 0);
//     shadowPath.moveTo(radius + 2, 2);

//     // Top edge
//     path.lineTo(size.width - radius, 0);
//     path.arcToPoint(
//       Offset(size.width, radius),
//       radius: const Radius.circular(radius),
//     );
//     shadowPath.lineTo(size.width - radius + 2, 2);
//     shadowPath.arcToPoint(
//       Offset(size.width + 2, radius + 2),
//       radius: const Radius.circular(radius),
//     );

//     // Right edge to notch
//     path.lineTo(size.width, notchY - notchRadius);
//     shadowPath.lineTo(size.width + 2, notchY - notchRadius + 2);

//     // Right notch
//     path.arcToPoint(
//       Offset(size.width, notchY + notchRadius),
//       radius: const Radius.circular(notchRadius),
//       clockwise: false,
//     );
//     shadowPath.arcToPoint(
//       Offset(size.width + 2, notchY + notchRadius + 2),
//       radius: const Radius.circular(notchRadius),
//       clockwise: false,
//     );

//     // Right edge from notch to bottom
//     path.lineTo(size.width, size.height - radius);
//     path.arcToPoint(
//       Offset(size.width - radius, size.height),
//       radius: const Radius.circular(radius),
//     );
//     shadowPath.lineTo(size.width + 2, size.height - radius + 2);
//     shadowPath.arcToPoint(
//       Offset(size.width - radius + 2, size.height + 2),
//       radius: const Radius.circular(radius),
//     );

//     // Bottom edge
//     path.lineTo(radius, size.height);
//     path.arcToPoint(
//       Offset(0, size.height - radius),
//       radius: const Radius.circular(radius),
//     );
//     shadowPath.lineTo(radius + 2, size.height + 2);
//     shadowPath.arcToPoint(
//       Offset(2, size.height - radius + 2),
//       radius: const Radius.circular(radius),
//     );

//     // Left edge to notch
//     path.lineTo(0, notchY + notchRadius);
//     shadowPath.lineTo(2, notchY + notchRadius + 2);

//     // Left notch
//     path.arcToPoint(
//       Offset(0, notchY - notchRadius),
//       radius: const Radius.circular(notchRadius),
//       clockwise: false,
//     );
//     shadowPath.arcToPoint(
//       Offset(2, notchY - notchRadius + 2),
//       radius: const Radius.circular(notchRadius),
//       clockwise: false,
//     );

//     // Left edge from notch to top
//     path.lineTo(0, radius);
//     path.arcToPoint(Offset(radius, 0), radius: const Radius.circular(radius));
//     shadowPath.lineTo(2, radius + 2);
//     shadowPath.arcToPoint(
//       Offset(radius + 2, 2),
//       radius: const Radius.circular(radius),
//     );

//     // Draw shadow first
//     shadowPath.close();
//     canvas.drawPath(shadowPath, shadowPaint);

//     // Draw main ticket shape
//     path.close();
//     canvas.drawPath(path, paint);

//     // Draw dotted line
//     _drawDottedLine(canvas, size, notchY);
//   }

//   void _drawDottedLine(Canvas canvas, Size size, double y) {
//     final paint = Paint()
//       ..color = Colors.grey[400]!
//       ..strokeWidth = 1.5;

//     const double dashWidth = 5.0;
//     const double dashSpace = 5.0;
//     double startX = 20.0;

//     while (startX < size.width - 20) {
//       canvas.drawLine(Offset(startX, y), Offset(startX + dashWidth, y), paint);
//       startX += dashWidth + dashSpace;
//     }
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }

// class TicketContent extends StatelessWidget {
//   const TicketContent({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Top section
//         Expanded(
//           flex: 3,
//           child: Row(
//             children: [
//               // Left side - Departure
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Departure',
//                       style: TextStyle(
//                         color: Colors.grey[600],
//                         fontSize: 12,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Row(
//                       children: [
//                         Image.asset(
//                           'assets/jazeera_logo.png', // You'll need to add this asset
//                           width: 60,
//                           height: 20,
//                           errorBuilder: (context, error, stackTrace) {
//                             return Container(
//                               width: 60,
//                               height: 20,
//                               decoration: BoxDecoration(
//                                 color: Colors.blue[600],
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               child: const Center(
//                                 child: Text(
//                                   'Jazeera',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 8,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                         const SizedBox(width: 12),
//                         const Text(
//                           '21:30',
//                           style: TextStyle(
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 4),
//                     const Text(
//                       'DXB',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.black54,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // Center - Flight path
//               Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'RUH',
//                     style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Container(
//                         width: 8,
//                         height: 8,
//                         decoration: const BoxDecoration(
//                           color: Colors.orange,
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                       Container(
//                         width: 80,
//                         height: 2,
//                         margin: const EdgeInsets.symmetric(horizontal: 4),
//                         child: CustomPaint(painter: DottedLinePainter()),
//                       ),
//                       const Icon(Icons.flight, color: Colors.orange, size: 20),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     '06H:0M',
//                     style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                   ),
//                 ],
//               ),

//               // Right side - Arrival
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Arrival',
//                       style: TextStyle(
//                         color: Colors.grey[600],
//                         fontSize: 12,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     const Text(
//                       '08:30',
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     const Text(
//                       'CAI',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.black54,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),

//         const SizedBox(height: 8),

//         // Bottom section
//         Expanded(
//           flex: 2,
//           child: Row(
//             children: [
//               // Return flight info
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Departure',
//                       style: TextStyle(
//                         color: Colors.grey[600],
//                         fontSize: 12,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Row(
//                       children: [
//                         Container(
//                           width: 60,
//                           height: 20,
//                           decoration: BoxDecoration(
//                             color: Colors.blue[600],
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: const Center(
//                             child: Text(
//                               'Jazeera',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 8,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         const Text(
//                           '21:30',
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const Text(
//                       'CAI',
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.black54,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // Center section
//               Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'RUH',
//                     style: TextStyle(fontSize: 10, color: Colors.grey[600]),
//                   ),
//                   const SizedBox(height: 4),
//                   Row(
//                     children: [
//                       Container(
//                         width: 6,
//                         height: 6,
//                         decoration: const BoxDecoration(
//                           color: Colors.orange,
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                       Container(
//                         width: 60,
//                         height: 2,
//                         margin: const EdgeInsets.symmetric(horizontal: 3),
//                         child: CustomPaint(painter: DottedLinePainter()),
//                       ),
//                       const Icon(Icons.flight, color: Colors.orange, size: 16),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     '06H:0M',
//                     style: TextStyle(fontSize: 10, color: Colors.grey[600]),
//                   ),
//                 ],
//               ),

//               // Right side - Return arrival
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Arrival',
//                       style: TextStyle(
//                         color: Colors.grey[600],
//                         fontSize: 12,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     const Text(
//                       '08:30',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const Text(
//                       'DXB',
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.black54,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),

//         // Bottom info
//         const SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               'Non Refundable',
//               style: TextStyle(
//                 color: Colors.red,
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const Text(
//               'EGP 596.230',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class DottedLinePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.grey[400]!
//       ..strokeWidth = 2;

//     const double dashWidth = 4.0;
//     const double dashSpace = 3.0;
//     double startX = 0;

//     while (startX < size.width) {
//       canvas.drawLine(
//         Offset(startX, size.height / 2),
//         Offset(startX + dashWidth, size.height / 2),
//         paint,
//       );
//       startX += dashWidth + dashSpace;
//     }
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }

// // Usage example
// Custom Ticket Painter
import 'package:flutter/material.dart';
import 'package:interview_caxita/core/theme/app_color/app_color.dart';

class TicketPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    final path = Path();
    final shadowPath = Path();

    const double radius = 16.0;
    const double notchRadius = 18.0;
    const double notchPosition = 0.77; // Position of notches

    final notchY = size.height * notchPosition;

    // Create shadow path (slightly offset)
    _createTicketPath(shadowPath, size, radius, notchRadius, notchY, 3, 3);
    shadowPath.close();
    canvas.drawPath(shadowPath, shadowPaint);

    // Create main ticket path
    _createTicketPath(path, size, radius, notchRadius, notchY, 0, 0);
    path.close();
    canvas.drawPath(path, paint);

    // Draw dotted line at notch position
    _drawHorizontalDottedLine(canvas, size, notchY);
  }

  void _createTicketPath(
    Path path,
    Size size,
    double radius,
    double notchRadius,
    double notchY,
    double offsetX,
    double offsetY,
  ) {
    // Start from top-left corner
    path.moveTo(radius + offsetX, offsetY);

    // Top edge
    path.lineTo(size.width - radius + offsetX, offsetY);
    path.arcToPoint(
      Offset(size.width + offsetX, radius + offsetY),
      radius: Radius.circular(radius),
    );

    // Right edge to notch
    path.lineTo(size.width + offsetX, notchY - notchRadius + offsetY);

    // Right notch (concave curve)
    path.arcToPoint(
      Offset(size.width + offsetX, notchY + notchRadius + offsetY),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // Right edge from notch to bottom
    path.lineTo(size.width + offsetX, size.height - radius + offsetY);
    path.arcToPoint(
      Offset(size.width - radius + offsetX, size.height + offsetY),
      radius: Radius.circular(radius),
    );

    // Bottom edge
    path.lineTo(radius + offsetX, size.height + offsetY);
    path.arcToPoint(
      Offset(offsetX, size.height - radius + offsetY),
      radius: Radius.circular(radius),
    );

    // Left edge to notch
    path.lineTo(offsetX, notchY + notchRadius + offsetY);

    // Left notch (concave curve)
    path.arcToPoint(
      Offset(offsetX, notchY - notchRadius + offsetY),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // Left edge from notch to top
    path.lineTo(offsetX, radius + offsetY);
    path.arcToPoint(
      Offset(radius + offsetX, offsetY),
      radius: Radius.circular(radius),
    );
  }

  void _drawHorizontalDottedLine(Canvas canvas, Size size, double y) {
    final paint = Paint()
      ..color = AppColor.kfadeGrey2
      ..strokeWidth = 1.5;

    const double dashWidth = 3.0;
    const double dashSpace = 4.0;
    double startX = 25.0;

    while (startX < size.width - 25) {
      canvas.drawLine(Offset(startX, y), Offset(startX + dashWidth, y), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// Dotted Line Painter for flight path
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[400]!
      ..strokeWidth = 1.5;

    const double dashWidth = 4.0;
    const double dashSpace = 3.0;
    double startX = 4.0;

    while (startX < size.width - 4) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// Horizontal Dotted Line Painter for separator
class HorizontalDottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColor.kfadeGrey2
      ..strokeWidth = 1;

    const double dashWidth = 5.0;
    const double dashSpace = 4.0;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
