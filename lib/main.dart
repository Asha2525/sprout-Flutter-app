// // // Task 4 — "Snap the World" Flutter App
// // // Device camera learning activity for Sprout
// // // Activity: "Find 5 electrical devices at home"
// // // Flow: Camera → Snap → Google ML Kit label → Match → Star reward

// // // ───────────────────────────────────────────────────────────────
// // //  FILE: pubspec.yaml
// // // ───────────────────────────────────────────────────────────────
// // /*
// // name: sprout_snap
// // description: Sprout camera learning activity

// // environment:
// //   sdk: ">=3.0.0 <4.0.0"

// // dependencies:
// //   flutter:
// //     sdk: flutter
// //   camera: ^0.10.5
// //   google_mlkit_image_labeling: ^0.11.0
// //   lottie: ^3.0.0
// //   audioplayers: ^5.2.1
// //   flutter_animate: ^4.5.0

// // flutter:
// //   uses-material-design: true
// //   assets:
// //     - assets/
// // */

// // // ───────────────────────────────────────────────────────────────
// // //  FILE: lib/main.dart
// // // ───────────────────────────────────────────────────────────────

// // import 'package:flutter/material.dart';
// // import 'package:camera/camera.dart';
// // import 'game_screen.dart';

// // List<CameraDescription> cameras = [];

// // Future<void> main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   cameras = await availableCameras();
// //   runApp(const SproutApp());
// // }

// // class SproutApp extends StatelessWidget {
// //   const SproutApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Sprout – Snap the World',
// //       debugShowCheckedModeBanner: false,
// //       theme: ThemeData(
// //         colorScheme: ColorScheme.fromSeed(
// //           seedColor: const Color(0xFF6C63FF),
// //           brightness: Brightness.light,
// //         ),
// //         fontFamily: 'Nunito',
// //       ),
// //       home: const HomeScreen(),
// //     );
// //   }
// // }

// // class HomeScreen extends StatelessWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             begin: Alignment.topCenter,
// //             end: Alignment.bottomCenter,
// //             colors: [Color(0xFFB3E5FC), Color(0xFFF9FBE7)],
// //           ),
// //         ),
// //         child: SafeArea(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               const Text('🌱', style: TextStyle(fontSize: 80)),
// //               const SizedBox(height: 12),
// //               const Text(
// //                 'Sprout',
// //                 style: TextStyle(
// //                   fontSize: 42,
// //                   fontWeight: FontWeight.w900,
// //                   color: Color(0xFF4527A0),
// //                   letterSpacing: 1,
// //                 ),
// //               ),
// //               const SizedBox(height: 8),
// //               const Text(
// //                 'Can you find 5 things\nthat use electricity?',
// //                 textAlign: TextAlign.center,
// //                 style: TextStyle(
// //                   fontSize: 20,
// //                   color: Color(0xFF5C6BC0),
// //                   fontWeight: FontWeight.w700,
// //                 ),
// //               ),
// //               const SizedBox(height: 40),
// //               _TargetGrid(),
// //               const SizedBox(height: 40),
// //               ElevatedButton(
// //                 onPressed: () => Navigator.push(
// //                   context,
// //                   MaterialPageRoute(
// //                     builder: (_) => GameScreen(cameras: cameras),
// //                   ),
// //                 ),
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFFE91E63),
// //                   foregroundColor: Colors.white,
// //                   padding: const EdgeInsets.symmetric(
// //                     horizontal: 40, vertical: 16,
// //                   ),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(40),
// //                   ),
// //                   elevation: 4,
// //                 ),
// //                 child: const Text(
// //                   'Start Snapping! 📸',
// //                   style: TextStyle(
// //                     fontSize: 22,
// //                     fontWeight: FontWeight.w900,
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class _TargetGrid extends StatelessWidget {
// //   final List<Map<String, String>> targets = const [
// //     {'emoji': '💡', 'name': 'Lamp'},
// //     {'emoji': '📺', 'name': 'TV'},
// //     {'emoji': '🖥️', 'name': 'Computer'},
// //     {'emoji': '📱', 'name': 'Phone'},
// //     {'emoji': '🎮', 'name': 'Game'},
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Wrap(
// //       alignment: WrapAlignment.center,
// //       spacing: 12,
// //       runSpacing: 12,
// //       children: targets.map((t) {
// //         return Container(
// //           width: 70,
// //           padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
// //           decoration: BoxDecoration(
// //             color: Colors.white.withOpacity(0.7),
// //             borderRadius: BorderRadius.circular(16),
// //             border: Border.all(color: Colors.white, width: 2),
// //           ),
// //           child: Column(
// //             children: [
// //               Text(t['emoji']!, style: const TextStyle(fontSize: 30)),
// //               const SizedBox(height: 4),
// //               Text(
// //                 t['name']!,
// //                 style: const TextStyle(
// //                   fontSize: 12,
// //                   fontWeight: FontWeight.w700,
// //                   color: Color(0xFF5C6BC0),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         );
// //       }).toList(),
// //     );
// //   }
// // }

// // // ───────────────────────────────────────────────────────────────
// // //  FILE: lib/game_screen.dart
// // // ───────────────────────────────────────────────────────────────

// import 'package:flutter/material.dart';
// import 'package:camera/camera.dart';
// import 'game_screen.dart';

// List<CameraDescription> cameras = [];

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   cameras = await availableCameras();
//   runApp(const SproutApp());
// }

// class SproutApp extends StatelessWidget {
//   const SproutApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Sprout',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF6C63FF),
//           brightness: Brightness.light,
//         ),
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Color(0xFFB3E5FC), Color(0xFFF9FBE7)],
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text('🌱', style: TextStyle(fontSize: 80)),
//               const SizedBox(height: 8),
//               const Text(
//                 'Sprout',
//                 style: TextStyle(
//                   fontSize: 44,
//                   fontWeight: FontWeight.w900,
//                   color: Color(0xFF4527A0),
//                   letterSpacing: 1,
//                 ),
//               ),
//               const SizedBox(height: 6),
//               const Text(
//                 'Choose your adventure!',
//                 style: TextStyle(
//                   fontSize: 18,
//                   color: Color(0xFF5C6BC0),
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               const SizedBox(height: 40),

//               // FLOWERS CARD
//               _ModeCard(
//                 emoji: '🌸',
//                 title: 'Find 5 Flowers',
//                 desc: 'Go outside and snap\n5 flowers or plants!',
//                 color: const Color(0xFFE91E63),
//                 onTap: () => Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => GameScreen(
//                       cameras: cameras,
//                       mode: 'flowers',
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // ELECTRIC CARD
//               _ModeCard(
//                 emoji: '⚡',
//                 title: 'Find 5 Electric Items',
//                 desc: 'Stay inside and snap\n5 electrical devices!',
//                 color: const Color(0xFF6C63FF),
//                 onTap: () => Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => GameScreen(
//                       cameras: cameras,
//                       mode: 'electric',
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ModeCard extends StatelessWidget {
//   final String emoji, title, desc;
//   final Color color;
//   final VoidCallback onTap;

//   const _ModeCard({
//     required this.emoji,
//     required this.title,
//     required this.desc,
//     required this.color,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 32),
//         padding: const EdgeInsets.all(24),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.85),
//           borderRadius: BorderRadius.circular(28),
//           border: Border.all(color: color.withOpacity(0.3), width: 2),
//           boxShadow: [
//             BoxShadow(
//               color: color.withOpacity(0.15),
//               blurRadius: 16,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Text(emoji, style: const TextStyle(fontSize: 52)),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w900,
//                       color: color,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     desc,
//                     style: const TextStyle(
//                       fontSize: 13,
//                       color: Color(0xFF7C6BC0),
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(Icons.arrow_forward_ios, color: color, size: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
// ───────────────────────────────────────────────────────────────
//  FILE: lib/main.dart
// ───────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'game_screen.dart';

List<CameraDescription> cameras = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  cameras = await availableCameras();
  runApp(const SproutApp());
}

class SproutApp extends StatelessWidget {
  const SproutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sprout – Snap the World',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        fontFamily: 'Nunito',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB3E5FC), Color(0xFFF9FBE7)],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🌱', style: TextStyle(fontSize: 80)),
              const SizedBox(height: 12),
              const Text(
                'Sprout',
                style: TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF4527A0),
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Choose your adventure!',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF5C6BC0),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 40),

              // FLOWERS CARD
              _ModeCard(
                emoji: '🌸',
                title: 'Find 5 Flowers',
                desc: 'Go outside and snap\n5 flowers or plants!',
                color: const Color(0xFFE91E63),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GameScreen(
                      cameras: cameras,
                      mode: 'flowers',
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ELECTRIC CARD
              _ModeCard(
                emoji: '⚡',
                title: 'Find 5 Electric Items',
                desc: 'Stay inside and snap\n5 electrical devices!',
                color: const Color(0xFF6C63FF),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GameScreen(
                      cameras: cameras,
                      mode: 'electric',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  final String emoji, title, desc;
  final Color color;
  final VoidCallback onTap;

  const _ModeCard({
    required this.emoji,
    required this.title,
    required this.desc,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 32),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.85),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: color.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 52)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF7C6BC0),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}