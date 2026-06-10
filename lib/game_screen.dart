// // // import 'dart:io';
// // // import 'package:flutter/material.dart';
// // // import 'package:camera/camera.dart';
// // // import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
// // // import 'package:flutter_animate/flutter_animate.dart';

// // // // Keywords that ML Kit might return for electrical devices
// // // const Map<String, List<String>> kDeviceKeywords = {
// // //   'Lamp': ['lamp', 'light', 'bulb', 'lighting', 'lantern', 'chandelier', 'flashlight'],
// // //   'TV': ['television', 'tv', 'monitor', 'display', 'screen', 'lcd'],
// // //   'Computer': ['computer', 'laptop', 'keyboard', 'desktop', 'pc', 'notebook'],
// // //   'Phone': ['phone', 'smartphone', 'mobile', 'iphone', 'android', 'tablet'],
// // //   'Game': ['game', 'controller', 'console', 'playstation', 'xbox', 'nintendo', 'joystick'],
// // //   'Fridge': ['refrigerator', 'fridge'],
// // //   'Microwave': ['microwave', 'oven', 'toaster'],
// // //   'Fan': ['fan', 'electric fan'],
// // //   'Radio': ['radio', 'speaker', 'stereo', 'bluetooth'],
// // //   'Vacuum': ['vacuum', 'cleaner', 'hoover'],
// // // };

// // // class GameScreen extends StatefulWidget {
// // //   final List<CameraDescription> cameras;

// // //   const GameScreen({super.key, required this.cameras});

// // //   @override
// // //   State<GameScreen> createState() => _GameScreenState();
// // // }

// // // class _GameScreenState extends State<GameScreen> {
// // //   late CameraController _controller;
// // //   bool _isInitialised = false;
// // //   bool _isProcessing = false;
// // //   String? _feedbackMsg;
// // //   bool _feedbackSuccess = false;
// // //   final Set<String> _foundDevices = {};
// // //   int get _foundCount => _foundDevices.length;
// // //   final int _targetCount = 5;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _initCamera();
// // //   }

// // //   Future<void> _initCamera() async {
// // //     _controller = CameraController(
// // //       widget.cameras.first,
// // //       ResolutionPreset.medium,
// // //       enableAudio: false,
// // //     );
// // //     await _controller.initialize();
// // //     if (mounted) setState(() => _isInitialised = true);
// // //   }

// // //   @override
// // //   void dispose() {
// // //     _controller.dispose();
// // //     super.dispose();
// // //   }

// // //   Future<void> _snapAndIdentify() async {
// // //     if (_isProcessing || !_controller.value.isInitialized) return;
// // //     setState(() {
// // //       _isProcessing = true;
// // //       _feedbackMsg = null;
// // //     });

// // //     try {
// // //       final XFile imageFile = await _controller.takePicture();
// // //       final inputImage = InputImage.fromFilePath(imageFile.path);
// // //       final labeler = ImageLabeler(
// // //         options: ImageLabelerOptions(confidenceThreshold: 0.25),
// // //       );
// // //       final labels = await labeler.processImage(inputImage);
// // //       await labeler.close();

// // //       String? matchedDevice;
// // //       for (final label in labels) {
// // //         final lowerLabel = label.label.toLowerCase();
// // //         for (final entry in kDeviceKeywords.entries) {
// // //           if (entry.value.any((kw) => lowerLabel.contains(kw))) {
// // //             matchedDevice = entry.key;
// // //             break;
// // //           }
// // //         }
// // //         if (matchedDevice != null) break;
// // //       }

// // //       if (matchedDevice != null) {
// // //         final isNew = !_foundDevices.contains(matchedDevice);
// // //         if (isNew) _foundDevices.add(matchedDevice);
// // //         setState(() {
// // //           _feedbackSuccess = true;
// // //           _feedbackMsg = isNew
// // //               ? '🌟 Yes! That\'s a $matchedDevice!'
// // //               : '😊 You already found a $matchedDevice!';
// // //         });
// // //         if (_foundCount >= _targetCount) {
// // //           await Future.delayed(const Duration(milliseconds: 800));
// // //           _showWinScreen();
// // //         }
// // //       } else {
// // //         final topLabels = labels.take(3).map((l) => l.label).join(', ');
// // //         setState(() {
// // //           _feedbackSuccess = false;
// // //           _feedbackMsg = topLabels.isNotEmpty
// // //               ? 'I see: $topLabels\nTry something electric!'
// // //               : 'Hmm, I\'m not sure!\nTry a different angle 🔍';
// // //         });
// // //       }
// // //     } catch (e) {
// // //       setState(() {
// // //         _feedbackSuccess = false;
// // //         _feedbackMsg = 'Oops! Try again 😊';
// // //       });
// // //     }

// // //     setState(() => _isProcessing = false);
// // //   }

// // //   void _showWinScreen() {
// // //     showDialog(
// // //       context: context,
// // //       barrierDismissible: false,
// // //       builder: (_) => WinDialog(
// // //         found: _foundDevices.toList(),
// // //         onPlayAgain: () {
// // //           Navigator.pop(context);
// // //           setState(() {
// // //             _foundDevices.clear();
// // //             _feedbackMsg = null;
// // //           });
// // //         },
// // //       ),
// // //     );
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.black,
// // //       body: Stack(
// // //         children: [
// // //           // Camera preview
// // //           if (_isInitialised)
// // //             Positioned.fill(child: CameraPreview(_controller))
// // //           else
// // //             const Center(child: CircularProgressIndicator(color: Colors.white)),

// // //           // Top HUD
// // //           SafeArea(
// // //             child: Padding(
// // //               padding: const EdgeInsets.all(16),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   // Back button
// // //                   GestureDetector(
// // //                     onTap: () => Navigator.pop(context),
// // //                     child: Container(
// // //                       padding: const EdgeInsets.all(8),
// // //                       decoration: BoxDecoration(
// // //                         color: Colors.black45,
// // //                         borderRadius: BorderRadius.circular(20),
// // //                       ),
// // //                       child: const Icon(Icons.close, color: Colors.white, size: 22),
// // //                     ),
// // //                   ),
// // //                   const SizedBox(height: 12),
// // //                   // Progress bar
// // //                   _ProgressBar(found: _foundCount, total: _targetCount),
// // //                 ],
// // //               ),
// // //             ),
// // //           ),

// // //           // Bottom controls
// // //           Positioned(
// // //             bottom: 0,
// // //             left: 0,
// // //             right: 0,
// // //             child: Container(
// // //               padding: const EdgeInsets.fromLTRB(24, 16, 24, 48),
// // //               decoration: BoxDecoration(
// // //                 gradient: LinearGradient(
// // //                   begin: Alignment.bottomCenter,
// // //                   end: Alignment.topCenter,
// // //                   colors: [Colors.black.withOpacity(0.7), Colors.transparent],
// // //                 ),
// // //               ),
// // //               child: Column(
// // //                 mainAxisSize: MainAxisSize.min,
// // //                 children: [
// // //                   // Feedback message
// // //                   if (_feedbackMsg != null)
// // //                     _FeedbackBubble(
// // //                       message: _feedbackMsg!,
// // //                       isSuccess: _feedbackSuccess,
// // //                     ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.2),
// // //                   const SizedBox(height: 16),
// // //                   // Snap button
// // //                   GestureDetector(
// // //                     onTap: _snapAndIdentify,
// // //                     child: AnimatedContainer(
// // //                       duration: const Duration(milliseconds: 150),
// // //                       width: 80,
// // //                       height: 80,
// // //                       decoration: BoxDecoration(
// // //                         shape: BoxShape.circle,
// // //                         color: _isProcessing
// // //                             ? Colors.white38
// // //                             : const Color(0xFFE91E63),
// // //                         border: Border.all(color: Colors.white, width: 3),
// // //                         boxShadow: [
// // //                           if (!_isProcessing)
// // //                             BoxShadow(
// // //                               color: const Color(0xFFE91E63).withOpacity(0.6),
// // //                               blurRadius: 20,
// // //                               spreadRadius: 2,
// // //                             )
// // //                         ],
// // //                       ),
// // //                       child: _isProcessing
// // //                           ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 3)
// // //                           : const Icon(Icons.camera_alt, color: Colors.white, size: 36),
// // //                     ),
// // //                   ),
// // //                   const SizedBox(height: 8),
// // //                   Text(
// // //                     _isProcessing ? 'Looking...' : 'Tap to snap!',
// // //                     style: const TextStyle(
// // //                       color: Colors.white70,
// // //                       fontSize: 14,
// // //                       fontWeight: FontWeight.w700,
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _ProgressBar extends StatelessWidget {
// // //   final int found, total;
// // //   const _ProgressBar({required this.found, required this.total});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// // //       decoration: BoxDecoration(
// // //         color: Colors.black54,
// // //         borderRadius: BorderRadius.circular(20),
// // //       ),
// // //       child: Row(
// // //         mainAxisSize: MainAxisSize.min,
// // //         children: [
// // //           Text(
// // //             '⚡ $found / $total',
// // //             style: const TextStyle(
// // //               color: Colors.white,
// // //               fontSize: 18,
// // //               fontWeight: FontWeight.w900,
// // //             ),
// // //           ),
// // //           const SizedBox(width: 10),
// // //           SizedBox(
// // //             width: 100,
// // //             child: ClipRRect(
// // //               borderRadius: BorderRadius.circular(8),
// // //               child: LinearProgressIndicator(
// // //                 value: found / total,
// // //                 backgroundColor: Colors.white24,
// // //                 valueColor: const AlwaysStoppedAnimation(Color(0xFFFFD740)),
// // //                 minHeight: 8,
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _FeedbackBubble extends StatelessWidget {
// // //   final String message;
// // //   final bool isSuccess;
// // //   const _FeedbackBubble({required this.message, required this.isSuccess});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
// // //       decoration: BoxDecoration(
// // //         color: isSuccess
// // //             ? const Color(0xFF1DE9B6).withOpacity(0.9)
// // //             : Colors.white.withOpacity(0.9),
// // //         borderRadius: BorderRadius.circular(20),
// // //       ),
// // //       child: Text(
// // //         message,
// // //         textAlign: TextAlign.center,
// // //         style: TextStyle(
// // //           fontSize: 16,
// // //           fontWeight: FontWeight.w700,
// // //           color: isSuccess ? const Color(0xFF004D40) : const Color(0xFF4527A0),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // class WinDialog extends StatelessWidget {
// // //   final List<String> found;
// // //   final VoidCallback onPlayAgain;
// // //   const WinDialog({super.key, required this.found, required this.onPlayAgain});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Dialog(
// // //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
// // //       child: Container(
// // //         padding: const EdgeInsets.all(28),
// // //         decoration: BoxDecoration(
// // //           borderRadius: BorderRadius.circular(28),
// // //           gradient: const LinearGradient(
// // //             begin: Alignment.topLeft,
// // //             end: Alignment.bottomRight,
// // //             colors: [Color(0xFFB3E5FC), Color(0xFFF9FBE7)],
// // //           ),
// // //         ),
// // //         child: Column(
// // //           mainAxisSize: MainAxisSize.min,
// // //           children: [
// // //             const Text('🎉', style: TextStyle(fontSize: 60))
// // //                 .animate()
// // //                 .scale(duration: 500.ms, curve: Curves.elasticOut),
// // //             const SizedBox(height: 8),
// // //             const Text(
// // //               'You\'re a Superstar!',
// // //               style: TextStyle(
// // //                 fontSize: 28,
// // //                 fontWeight: FontWeight.w900,
// // //                 color: Color(0xFFE91E63),
// // //               ),
// // //             ),
// // //             const SizedBox(height: 8),
// // //             Text(
// // //               'You found ${found.length} electrical devices!',
// // //               textAlign: TextAlign.center,
// // //               style: const TextStyle(
// // //                 fontSize: 16,
// // //                 color: Color(0xFF5C6BC0),
// // //                 fontWeight: FontWeight.w700,
// // //               ),
// // //             ),
// // //             const SizedBox(height: 16),
// // //             Wrap(
// // //               alignment: WrapAlignment.center,
// // //               spacing: 8,
// // //               runSpacing: 8,
// // //               children: found.map((d) {
// // //                 return Container(
// // //                   padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
// // //                   decoration: BoxDecoration(
// // //                     color: const Color(0xFF6C63FF).withOpacity(0.12),
// // //                     borderRadius: BorderRadius.circular(20),
// // //                     border: Border.all(color: const Color(0xFF6C63FF), width: 1.5),
// // //                   ),
// // //                   child: Text(
// // //                     d,
// // //                     style: const TextStyle(
// // //                       color: Color(0xFF4527A0),
// // //                       fontWeight: FontWeight.w700,
// // //                     ),
// // //                   ),
// // //                 );
// // //               }).toList(),
// // //             ),
// // //             const SizedBox(height: 24),
// // //             Row(
// // //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // //               children: [
// // //                 TextButton(
// // //                   onPressed: () => Navigator.popUntil(
// // //                     context, (route) => route.isFirst,
// // //                   ),
// // //                   child: const Text('Home 🏠'),
// // //                 ),
// // //                 ElevatedButton(
// // //                   onPressed: onPlayAgain,
// // //                   style: ElevatedButton.styleFrom(
// // //                     backgroundColor: const Color(0xFFE91E63),
// // //                     foregroundColor: Colors.white,
// // //                     shape: RoundedRectangleBorder(
// // //                       borderRadius: BorderRadius.circular(30),
// // //                     ),
// // //                   ),
// // //                   child: const Text(
// // //                     'Play Again! 🔄',
// // //                     style: TextStyle(fontWeight: FontWeight.w900),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // import 'package:flutter/material.dart';
// // import 'package:camera/camera.dart';
// // import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
// // import 'package:flutter_animate/flutter_animate.dart';

// // const Map<String, List<String>> kFlowerKeywords = {
// //   'Rose': ['rose', 'petal', 'blossom', 'bloom', 'red flower', 'pink flower'],
// //   'Sunflower': ['sunflower', 'daisy', 'yellow flower', 'wildflower'],
// //   'Leaf': ['leaf', 'leaves', 'foliage', 'plant', 'herb', 'vegetation'],
// //   'Grass': ['grass', 'lawn', 'turf', 'ground cover', 'grassland', 'meadow'],
// //   'Tree': ['tree', 'branch', 'trunk', 'bark', 'wood', 'forest'],
// //   'Flower': ['flower', 'floral', 'bouquet', 'garden', 'petal', 'flowering plant'],
// //   'Shrub': ['shrub', 'bush', 'hedge', 'twig', 'stem'],
// //   'Moss': ['moss', 'lichen', 'fern', 'algae', 'nature'],
// // };

// // const Map<String, List<String>> kElectricKeywords = {
// //   'Lamp': ['lamp', 'light', 'bulb', 'lighting', 'lantern', 'flashlight'],
// //   'TV': ['television', 'tv', 'monitor', 'display', 'screen', 'lcd'],
// //   'Computer': ['computer', 'laptop', 'keyboard', 'desktop', 'pc', 'notebook'],
// //   'Phone': ['phone', 'smartphone', 'mobile', 'iphone', 'android', 'tablet'],
// //   'Fridge': ['refrigerator', 'fridge'],
// //   'Microwave': ['microwave', 'oven', 'toaster'],
// //   'Fan': ['fan', 'electric fan'],
// //   'Speaker': ['radio', 'speaker', 'stereo', 'bluetooth'],
// //   'Charger': ['charger', 'cable', 'wire', 'plug', 'socket', 'outlet'],
// //   'Remote': ['remote', 'controller'],
// // };

// // class GameScreen extends StatefulWidget {
// //   final List<CameraDescription> cameras;
// //   final String mode;

// //   const GameScreen({super.key, required this.cameras, required this.mode});

// //   @override
// //   State<GameScreen> createState() => _GameScreenState();
// // }

// // class _GameScreenState extends State<GameScreen> {
// //   late CameraController _controller;
// //   bool _isInitialised = false;
// //   bool _isProcessing = false;
// //   String? _feedbackMsg;
// //   bool _feedbackSuccess = false;
// //   final Set<String> _foundItems = {};
// //   int get _foundCount => _foundItems.length;
// //   final int _targetCount = 5;

// //   bool get isFlowers => widget.mode == 'flowers';

// //   Map<String, List<String>> get keywords =>
// //       isFlowers ? kFlowerKeywords : kElectricKeywords;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initCamera();
// //   }

// //   Future<void> _initCamera() async {
// //     _controller = CameraController(
// //       widget.cameras.first,
// //       ResolutionPreset.medium,
// //       enableAudio: false,
// //     );
// //     await _controller.initialize();
// //     if (mounted) setState(() => _isInitialised = true);
// //   }

// //   @override
// //   void dispose() {
// //     _controller.dispose();
// //     super.dispose();
// //   }

// //   Future<void> _snapAndIdentify() async {
// //     if (_isProcessing || !_controller.value.isInitialized) return;
// //     setState(() {
// //       _isProcessing = true;
// //       _feedbackMsg = null;
// //     });

// //     try {
// //       final XFile imageFile = await _controller.takePicture();
// //       final inputImage = InputImage.fromFilePath(imageFile.path);
// //       final labeler = ImageLabeler(
// //         options: ImageLabelerOptions(confidenceThreshold: 0.20),
// //       );
// //       final labels = await labeler.processImage(inputImage);
// //       await labeler.close();

// //       String? matchedItem;
// //       for (final label in labels) {
// //         final lowerLabel = label.label.toLowerCase();
// //         for (final entry in keywords.entries) {
// //           if (entry.value.any((kw) => lowerLabel.contains(kw))) {
// //             matchedItem = entry.key;
// //             break;
// //           }
// //         }
// //         if (matchedItem != null) break;
// //       }

// //       if (matchedItem != null) {
// //         final isNew = !_foundItems.contains(matchedItem);
// //         if (isNew) _foundItems.add(matchedItem);
// //         setState(() {
// //           _feedbackSuccess = true;
// //           _feedbackMsg = isNew
// //               ? (isFlowers
// //                   ? '🌟 Beautiful! That\'s a $matchedItem!'
// //                   : '⚡ Yes! That\'s a $matchedItem!')
// //               : '😊 Already found a $matchedItem! Try another!';
// //         });
// //         if (_foundCount >= _targetCount) {
// //           await Future.delayed(const Duration(milliseconds: 800));
// //           _showWinScreen();
// //         }
// //       } else {
// //         final topLabels = labels.take(3).map((l) => l.label).join(', ');
// //         setState(() {
// //           _feedbackSuccess = false;
// //           _feedbackMsg = topLabels.isNotEmpty
// //               ? 'I see: $topLabels\n${isFlowers ? "Try a plant or flower! 🌸" : "Try an electric device! ⚡"}'
// //               : isFlowers
// //                   ? 'Try pointing at a flower or leaf! 🌿'
// //                   : 'Try pointing at a lamp or screen! 💡';
// //         });
// //       }
// //     } catch (e) {
// //       setState(() {
// //         _feedbackSuccess = false;
// //         _feedbackMsg = 'Oops! Try again 😊';
// //       });
// //     }

// //     setState(() => _isProcessing = false);
// //   }

// //   void _showWinScreen() {
// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (_) => WinDialog(
// //         found: _foundItems.toList(),
// //         isFlowers: isFlowers,
// //         onPlayAgain: () {
// //           Navigator.pop(context);
// //           setState(() {
// //             _foundItems.clear();
// //             _feedbackMsg = null;
// //           });
// //         },
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final color = isFlowers ? const Color(0xFFE91E63) : const Color(0xFF6C63FF);
// //     final icon = isFlowers ? '🌸' : '⚡';

// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: Stack(
// //         children: [
// //           if (_isInitialised)
// //             Positioned.fill(child: CameraPreview(_controller))
// //           else
// //             const Center(
// //                 child: CircularProgressIndicator(color: Colors.white)),

// //           SafeArea(
// //             child: Padding(
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   GestureDetector(
// //                     onTap: () => Navigator.pop(context),
// //                     child: Container(
// //                       padding: const EdgeInsets.all(8),
// //                       decoration: BoxDecoration(
// //                         color: Colors.black45,
// //                         borderRadius: BorderRadius.circular(20),
// //                       ),
// //                       child: const Icon(Icons.arrow_back,
// //                           color: Colors.white, size: 22),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 12),
// //                   _ProgressBar(
// //                     found: _foundCount,
// //                     total: _targetCount,
// //                     icon: icon,
// //                     color: color,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),

// //           Positioned(
// //             bottom: 0, left: 0, right: 0,
// //             child: Container(
// //               padding: const EdgeInsets.fromLTRB(24, 16, 24, 48),
// //               decoration: BoxDecoration(
// //                 gradient: LinearGradient(
// //                   begin: Alignment.bottomCenter,
// //                   end: Alignment.topCenter,
// //                   colors: [Colors.black.withOpacity(0.75), Colors.transparent],
// //                 ),
// //               ),
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   if (_feedbackMsg != null)
// //                     _FeedbackBubble(
// //                       message: _feedbackMsg!,
// //                       isSuccess: _feedbackSuccess,
// //                     ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.2),
// //                   const SizedBox(height: 16),
// //                   GestureDetector(
// //                     onTap: _snapAndIdentify,
// //                     child: AnimatedContainer(
// //                       duration: const Duration(milliseconds: 150),
// //                       width: 80, height: 80,
// //                       decoration: BoxDecoration(
// //                         shape: BoxShape.circle,
// //                         color: _isProcessing ? Colors.white38 : color,
// //                         border: Border.all(color: Colors.white, width: 3),
// //                         boxShadow: [
// //                           if (!_isProcessing)
// //                             BoxShadow(
// //                               color: color.withOpacity(0.6),
// //                               blurRadius: 20, spreadRadius: 2,
// //                             )
// //                         ],
// //                       ),
// //                       child: _isProcessing
// //                           ? const CircularProgressIndicator(
// //                               color: Colors.white, strokeWidth: 3)
// //                           : const Icon(Icons.camera_alt,
// //                               color: Colors.white, size: 36),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 8),
// //                   Text(
// //                     _isProcessing ? 'Looking...' : 'Tap to snap! $icon',
// //                     style: const TextStyle(
// //                       color: Colors.white70, fontSize: 14,
// //                       fontWeight: FontWeight.w700,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _ProgressBar extends StatelessWidget {
// //   final int found, total;
// //   final String icon;
// //   final Color color;
// //   const _ProgressBar(
// //       {required this.found, required this.total,
// //        required this.icon, required this.color});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //       decoration: BoxDecoration(
// //         color: Colors.black54,
// //         borderRadius: BorderRadius.circular(20),
// //       ),
// //       child: Row(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Text('$icon $found / $total',
// //             style: const TextStyle(color: Colors.white, fontSize: 18,
// //                 fontWeight: FontWeight.w900)),
// //           const SizedBox(width: 10),
// //           SizedBox(
// //             width: 100,
// //             child: ClipRRect(
// //               borderRadius: BorderRadius.circular(8),
// //               child: LinearProgressIndicator(
// //                 value: found / total,
// //                 backgroundColor: Colors.white24,
// //                 valueColor: AlwaysStoppedAnimation(color),
// //                 minHeight: 8,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _FeedbackBubble extends StatelessWidget {
// //   final String message;
// //   final bool isSuccess;
// //   const _FeedbackBubble({required this.message, required this.isSuccess});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
// //       decoration: BoxDecoration(
// //         color: isSuccess
// //             ? const Color(0xFF1DE9B6).withOpacity(0.9)
// //             : Colors.white.withOpacity(0.9),
// //         borderRadius: BorderRadius.circular(20),
// //       ),
// //       child: Text(message,
// //         textAlign: TextAlign.center,
// //         style: TextStyle(
// //           fontSize: 16, fontWeight: FontWeight.w700,
// //           color: isSuccess ? const Color(0xFF004D40) : const Color(0xFF4527A0),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class WinDialog extends StatelessWidget {
// //   final List<String> found;
// //   final bool isFlowers;
// //   final VoidCallback onPlayAgain;
// //   const WinDialog(
// //       {super.key, required this.found,
// //        required this.isFlowers, required this.onPlayAgain});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Dialog(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
// //       child: Container(
// //         padding: const EdgeInsets.all(28),
// //         decoration: BoxDecoration(
// //           borderRadius: BorderRadius.circular(28),
// //           gradient: const LinearGradient(
// //             begin: Alignment.topLeft, end: Alignment.bottomRight,
// //             colors: [Color(0xFFB3E5FC), Color(0xFFF9FBE7)],
// //           ),
// //         ),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Text(isFlowers ? '🌸' : '⚡',
// //                 style: const TextStyle(fontSize: 60))
// //                 .animate()
// //                 .scale(duration: 500.ms, curve: Curves.elasticOut),
// //             const SizedBox(height: 8),
// //             Text(
// //               isFlowers ? 'Nature Superstar!' : 'Electric Superstar!',
// //               style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900,
// //                   color: Color(0xFFE91E63)),
// //             ),
// //             const SizedBox(height: 8),
// //             Text(
// //               'You found ${found.length} ${isFlowers ? "plants & flowers" : "electrical devices"}!',
// //               textAlign: TextAlign.center,
// //               style: const TextStyle(fontSize: 15, color: Color(0xFF5C6BC0),
// //                   fontWeight: FontWeight.w700),
// //             ),
// //             const SizedBox(height: 16),
// //             Wrap(
// //               alignment: WrapAlignment.center,
// //               spacing: 8, runSpacing: 8,
// //               children: found.map((d) => Container(
// //                 padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
// //                 decoration: BoxDecoration(
// //                   color: const Color(0xFF6C63FF).withOpacity(0.12),
// //                   borderRadius: BorderRadius.circular(20),
// //                   border: Border.all(color: const Color(0xFF6C63FF), width: 1.5),
// //                 ),
// //                 child: Text(d, style: const TextStyle(
// //                     color: Color(0xFF4527A0), fontWeight: FontWeight.w700)),
// //               )).toList(),
// //             ),
// //             const SizedBox(height: 24),
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //               children: [
// //                 TextButton(
// //                   onPressed: () => Navigator.popUntil(
// //                       context, (route) => route.isFirst),
// //                   child: const Text('Home 🏠'),
// //                 ),
// //                 ElevatedButton(
// //                   onPressed: onPlayAgain,
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: const Color(0xFFE91E63),
// //                     foregroundColor: Colors.white,
// //                     shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(30)),
// //                   ),
// //                   child: const Text('Play Again! 🔄',
// //                       style: TextStyle(fontWeight: FontWeight.w900)),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// // ───────────────────────────────────────────────────────────────
// //  FILE: lib/game_screen.dart
// // ───────────────────────────────────────────────────────────────

// import 'package:flutter/material.dart';
// import 'package:camera/camera.dart';
// import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
// import 'package:flutter_animate/flutter_animate.dart';

// // ─── FLOWER / NATURE keywords ────────────────────────────────
// // These match the ACTUAL labels ML Kit returns on-device.
// const Map<String, List<String>> kFlowerKeywords = {
//   'Flower': [
//     'flower',
//     'flowering plant',
//     'petal',
//     'rose',
//     'sunflower',
//     'daisy',
//     'tulip',
//     'orchid',
//     'lily',
//     'blossom',
//     'wildflower',
//     'annual plant',
//     'botany',
//     'flora',
//     'garden',
//     'bouquet',
//     'floral',
//   ],
//   'Leaf': [
//     'leaf',
//     'leaves',
//     'foliage',
//     'vegetation',
//     'herb',
//     'terrestrial plant',
//     'vascular plant',
//     'groundcover',
//     'houseplant',
//   ],
//   'Tree': [
//     'tree',
//     'trunk',
//     'branch',
//     'woody plant',
//     'forest',
//     'jungle',
//     'bark',
//     'nature',
//     'wood',
//   ],
//   'Grass': [
//     'grass',
//     'lawn',
//     'grassland',
//     'meadow',
//     'turf',
//     'field',
//     'ground cover',
//   ],
//   'Shrub / Bush': [
//     'shrub',
//     'bush',
//     'hedge',
//     'twig',
//     'stem',
//     'succulent',
//     'cactus',
//     'plant stem',
//   ],
//   'Moss / Fern': [
//     'moss',
//     'fern',
//     'lichen',
//     'algae',
//   ],
// };

// // ─── ELECTRICAL DEVICE keywords ──────────────────────────────
// // ML Kit often returns generic category labels, so we cover ALL
// // possible variants including multi-word labels it actually uses.
// const Map<String, List<String>> kElectricKeywords = {
//   'TV / Screen': [
//     'television',
//     'tv',
//     'display device',
//     'output device',
//     'screen',
//     'monitor',
//     'flat panel display',
//     'led-backlit lcd display',
//     'lcd television',
//     'multimedia',
//     'home theater',
//     'projector',
//     'cathode ray tube',
//   ],
//   'Computer': [
//     'computer',
//     'laptop',
//     'personal computer',
//     'netbook',
//     'macbook',
//     'desktop computer',
//     'computer hardware',
//     'computer keyboard',
//     'input device',
//     'peripheral',
//     'tablet computer',
//     'ipad',
//   ],
//   'Phone': [
//     'mobile phone',
//     'smartphone',
//     'telephone',
//     'communication device',
//     'iphone',
//     'android',
//     'gadget',
//     'portable communications device',
//     'feature phone',
//     'handheld device',
//   ],
//   'Lamp / Light': [
//     'lamp',
//     'light',
//     'light fixture',
//     'lighting',
//     'light bulb',
//     'electric light',
//     'light-emitting diode',
//     'fluorescent lamp',
//     'incandescent light bulb',
//     'street light',
//     'flashlight',
//     'torch',
//     'lantern',
//     'chandelier',
//     'sconce',
//   ],
//   'Fridge': [
//     'refrigerator',
//     'fridge',
//     'major appliance',
//     'kitchen appliance',
//     'freezer',
//   ],
//   'Microwave / Oven': [
//     'microwave oven',
//     'microwave',
//     'oven',
//     'toaster',
//     'toaster oven',
//     'small appliance',
//     'kitchen appliance',
//     'cooking range',
//   ],
//   'Fan': [
//     'fan',
//     'ceiling fan',
//     'mechanical fan',
//     'electric fan',
//     'table fan',
//   ],
//   'Speaker': [
//     'loudspeaker',
//     'speaker',
//     'audio equipment',
//     'sound equipment',
//     'subwoofer',
//     'radio',
//     'stereo',
//     'bluetooth speaker',
//     'home theater',
//     'amplifier',
//   ],
//   'Remote': [
//     'remote control',
//     'remote',
//     'controller',
//     'joystick',
//   ],
//   'Charger / Cable': [
//     'cable',
//     'electrical cable',
//     'power supply',
//     'battery charger',
//     'usb',
//     'extension cord',
//     'electrical connector',
//     'power cord',
//     'adapter',
//     'plug',
//     'socket',
//     'outlet',
//     'electronics',
//   ],
// };

// // ─── GameScreen ───────────────────────────────────────────────

// class GameScreen extends StatefulWidget {
//   final List<CameraDescription> cameras;
//   final String mode; // 'flowers' or 'electric'

//   const GameScreen({super.key, required this.cameras, required this.mode});

//   @override
//   State<GameScreen> createState() => _GameScreenState();
// }

// class _GameScreenState extends State<GameScreen> {
//   late CameraController _controller;
//   bool _isInitialised = false;
//   bool _isProcessing = false;
//   String? _feedbackMsg;
//   bool _feedbackSuccess = false;
//   final Set<String> _foundItems = {};

//   int get _foundCount => _foundItems.length;
//   final int _targetCount = 5;
//   bool get isFlowers => widget.mode == 'flowers';
//   Map<String, List<String>> get keywords =>
//       isFlowers ? kFlowerKeywords : kElectricKeywords;

//   @override
//   void initState() {
//     super.initState();
//     _initCamera();
//   }

//   Future<void> _initCamera() async {
//     _controller = CameraController(
//       widget.cameras.first,
//       ResolutionPreset.high, // higher res → better ML accuracy
//       enableAudio: false,
//     );
//     await _controller.initialize();
//     if (mounted) setState(() => _isInitialised = true);
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Future<void> _snapAndIdentify() async {
//     if (_isProcessing || !_controller.value.isInitialized) return;
//     setState(() {
//       _isProcessing = true;
//       _feedbackMsg = null;
//     });

//     try {
//       final XFile imageFile = await _controller.takePicture();
//       final inputImage = InputImage.fromFilePath(imageFile.path);

//       // ── Raised threshold: 0.45 removes noise while keeping good hits ──
//       final labeler = ImageLabeler(
//         options: ImageLabelerOptions(confidenceThreshold: 0.45),
//       );
//       final labels = await labeler.processImage(inputImage);
//       await labeler.close();

//       // ── DEBUG: print all labels to console while testing ──────────────
//       debugPrint('=== ML Labels (${labels.length}) ===');
//       for (final l in labels) {
//         debugPrint(
//             '  "${l.label}"  conf=${(l.confidence * 100).toStringAsFixed(1)}%');
//       }
//       // ──────────────────────────────────────────────────────────────────

//       String? matchedItem;

//       // ── Two-way contains: catches "television" ↔ "tv" mismatches ──────
//       outerLoop:
//       for (final label in labels) {
//         final lowerLabel = label.label.toLowerCase();
//         for (final entry in keywords.entries) {
//           for (final kw in entry.value) {
//             if (lowerLabel.contains(kw) || kw.contains(lowerLabel)) {
//               matchedItem = entry.key;
//               break outerLoop; // found best match — stop scanning
//             }
//           }
//         }
//       }

//       if (matchedItem != null) {
//         final isNew = !_foundItems.contains(matchedItem);
//         if (isNew) _foundItems.add(matchedItem);
//         setState(() {
//           _feedbackSuccess = true;
//           _feedbackMsg = isNew
//               ? (isFlowers
//                   ? '🌟 Beautiful! That\'s a $matchedItem!'
//                   : '⚡ Yes! That\'s a $matchedItem!')
//               : '😊 Already found $matchedItem! Try another!';
//         });
//         if (_foundCount >= _targetCount) {
//           await Future.delayed(const Duration(milliseconds: 800));
//           _showWinScreen();
//         }
//       } else {
//         // Show what we DID see so the user understands and can re-angle
//         final topLabels = labels.take(3).map((l) => l.label).join(', ');
//         setState(() {
//           _feedbackSuccess = false;
//           _feedbackMsg = topLabels.isNotEmpty
//               ? 'I see: $topLabels\n${isFlowers ? "Try a plant or flower! 🌸" : "Try an electric device! ⚡"}'
//               : isFlowers
//                   ? 'Point at a flower or leaf! 🌿'
//                   : 'Point at a lamp, phone, or screen! 💡';
//         });
//       }
//     } catch (e) {
//       debugPrint('Snap error: $e');
//       setState(() {
//         _feedbackSuccess = false;
//         _feedbackMsg = 'Oops! Try again 😊';
//       });
//     }

//     setState(() => _isProcessing = false);
//   }

//   void _showWinScreen() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => WinDialog(
//         found: _foundItems.toList(),
//         isFlowers: isFlowers,
//         onPlayAgain: () {
//           Navigator.pop(context);
//           setState(() {
//             _foundItems.clear();
//             _feedbackMsg = null;
//           });
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final color =
//         isFlowers ? const Color(0xFFE91E63) : const Color(0xFF6C63FF);
//     final icon = isFlowers ? '🌸' : '⚡';

//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           // ── Camera preview ──────────────────────────────────
//           if (_isInitialised)
//             Positioned.fill(child: CameraPreview(_controller))
//           else
//             const Center(
//                 child: CircularProgressIndicator(color: Colors.white)),

//           // ── Top HUD ─────────────────────────────────────────
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   GestureDetector(
//                     onTap: () => Navigator.pop(context),
//                     child: Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Colors.black45,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: const Icon(Icons.arrow_back,
//                           color: Colors.white, size: 22),
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   _ProgressBar(
//                     found: _foundCount,
//                     total: _targetCount,
//                     icon: icon,
//                     color: color,
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // ── Bottom controls ──────────────────────────────────
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               padding: const EdgeInsets.fromLTRB(24, 16, 24, 48),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                   colors: [
//                     Colors.black.withOpacity(0.75),
//                     Colors.transparent
//                   ],
//                 ),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   if (_feedbackMsg != null)
//                     _FeedbackBubble(
//                       message: _feedbackMsg!,
//                       isSuccess: _feedbackSuccess,
//                     ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.2),
//                   const SizedBox(height: 16),

//                   // Snap button
//                   GestureDetector(
//                     onTap: _snapAndIdentify,
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 150),
//                       width: 80,
//                       height: 80,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: _isProcessing ? Colors.white38 : color,
//                         border: Border.all(color: Colors.white, width: 3),
//                         boxShadow: [
//                           if (!_isProcessing)
//                             BoxShadow(
//                               color: color.withOpacity(0.6),
//                               blurRadius: 20,
//                               spreadRadius: 2,
//                             ),
//                         ],
//                       ),
//                       child: _isProcessing
//                           ? const CircularProgressIndicator(
//                               color: Colors.white, strokeWidth: 3)
//                           : const Icon(Icons.camera_alt,
//                               color: Colors.white, size: 36),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     _isProcessing ? 'Looking...' : 'Tap to snap! $icon',
//                     style: const TextStyle(
//                       color: Colors.white70,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Progress Bar ─────────────────────────────────────────────

// class _ProgressBar extends StatelessWidget {
//   final int found, total;
//   final String icon;
//   final Color color;

//   const _ProgressBar({
//     required this.found,
//     required this.total,
//     required this.icon,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       decoration: BoxDecoration(
//         color: Colors.black54,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             '$icon $found / $total',
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.w900,
//             ),
//           ),
//           const SizedBox(width: 10),
//           SizedBox(
//             width: 100,
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(8),
//               child: LinearProgressIndicator(
//                 value: found / total,
//                 backgroundColor: Colors.white24,
//                 valueColor: AlwaysStoppedAnimation(color),
//                 minHeight: 8,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Feedback Bubble ──────────────────────────────────────────

// class _FeedbackBubble extends StatelessWidget {
//   final String message;
//   final bool isSuccess;

//   const _FeedbackBubble(
//       {required this.message, required this.isSuccess});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//       decoration: BoxDecoration(
//         color: isSuccess
//             ? const Color(0xFF1DE9B6).withOpacity(0.9)
//             : Colors.white.withOpacity(0.9),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         message,
//         textAlign: TextAlign.center,
//         style: TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.w700,
//           color: isSuccess
//               ? const Color(0xFF004D40)
//               : const Color(0xFF4527A0),
//         ),
//       ),
//     );
//   }
// }

// // ─── Win Dialog ───────────────────────────────────────────────

// class WinDialog extends StatelessWidget {
//   final List<String> found;
//   final bool isFlowers;
//   final VoidCallback onPlayAgain;

//   const WinDialog({
//     super.key,
//     required this.found,
//     required this.isFlowers,
//     required this.onPlayAgain,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
//       child: Container(
//         padding: const EdgeInsets.all(28),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(28),
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Color(0xFFB3E5FC), Color(0xFFF9FBE7)],
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               isFlowers ? '🌸' : '⚡',
//               style: const TextStyle(fontSize: 60),
//             ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
//             const SizedBox(height: 8),
//             Text(
//               isFlowers ? 'Nature Superstar! 🌿' : 'Electric Superstar! ⚡',
//               style: const TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.w900,
//                 color: Color(0xFFE91E63),
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'You found ${found.length} '
//               '${isFlowers ? "plants & flowers" : "electrical devices"}!',
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 15,
//                 color: Color(0xFF5C6BC0),
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Wrap(
//               alignment: WrapAlignment.center,
//               spacing: 8,
//               runSpacing: 8,
//               children: found
//                   .map(
//                     (d) => Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 14, vertical: 6),
//                       decoration: BoxDecoration(
//                         color:
//                             const Color(0xFF6C63FF).withOpacity(0.12),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                             color: const Color(0xFF6C63FF), width: 1.5),
//                       ),
//                       child: Text(
//                         d,
//                         style: const TextStyle(
//                           color: Color(0xFF4527A0),
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                   )
//                   .toList(),
//             ),
//             const SizedBox(height: 24),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 TextButton(
//                   onPressed: () =>
//                       Navigator.popUntil(context, (r) => r.isFirst),
//                   child: const Text('Home 🏠'),
//                 ),
//                 ElevatedButton(
//                   onPressed: onPlayAgain,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFE91E63),
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                   ),
//                   child: const Text(
//                     'Play Again! 🔄',
//                     style: TextStyle(fontWeight: FontWeight.w900),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:http/http.dart' as http;

const String kApiKey = 'YOUR_API_KEY_HERE';

class GameScreen extends StatefulWidget {
  final List<CameraDescription> cameras;
  final String mode;
  const GameScreen({super.key, required this.cameras, required this.mode});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late CameraController _controller;
  bool _isInitialised = false;
  bool _isProcessing = false;
  String? _feedbackMsg;
  bool _feedbackSuccess = false;
  final Set<String> _foundDevices = {};
  int get _foundCount => _foundDevices.length;
  final int _targetCount = 5;

  bool get isElectric => widget.mode == 'electric';

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    _controller = CameraController(
      widget.cameras.first,
      ResolutionPreset.medium,
      enableAudio: false,
    );
    await _controller.initialize();
    if (mounted) setState(() => _isInitialised = true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _snapAndIdentify() async {
    if (_isProcessing || !_controller.value.isInitialized) return;
    setState(() {
      _isProcessing = true;
      _feedbackMsg = null;
    });

    try {
      final XFile imageFile = await _controller.takePicture();
      final bytes = await File(imageFile.path).readAsBytes();
      final base64Image = base64Encode(bytes);

      final url =
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$kApiKey';

      final prompt = isElectric
          ? "Look at this image. Is there any electrical device visible? "
            "Examples: TV, Laptop, Phone, Fan, Fridge, Microwave, Lamp, "
            "Speaker, Remote, Charger, Keyboard, Mouse, Printer, Camera, "
            "Air Conditioner, Washing Machine, Router. "
            "Reply with ONLY a JSON object, no extra text, no markdown: "
            "{\"found\": true, \"device\": \"Lamp\"} "
            "or {\"found\": false, \"seen\": \"describe what you see\"}"
          : "Look at this image. Is there any plant or flower visible? "
            "Examples: Flower, Rose, Sunflower, Leaf, Tree, Grass, Shrub, "
            "Moss, Fern, Cactus, Bush, Plant, Daisy, Tulip, Orchid. "
            "Reply with ONLY a JSON object, no extra text, no markdown: "
            "{\"found\": true, \"device\": \"Rose\"} "
            "or {\"found\": false, \"seen\": \"describe what you see\"}";

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt},
                {
                  "inline_data": {
                    "mime_type": "image/jpeg",
                    "data": base64Image
                  }
                }
              ]
            }
          ],
          "generationConfig": {
            "temperature": 0.1,
            "maxOutputTokens": 100,
          }
        }),
      );

      if (response.statusCode != 200) {
        setState(() {
          _feedbackSuccess = false;
          _feedbackMsg =
              'Error ${response.statusCode}. Check API key & internet.';
        });
        setState(() => _isProcessing = false);
        return;
      }

      final data = jsonDecode(response.body);
      final rawText =
          data['candidates'][0]['content']['parts'][0]['text'] as String;

      final cleanText = rawText
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();

      final result = jsonDecode(cleanText);
      final bool found = result['found'] == true;

      if (found) {
        final String deviceName = result['device'] ?? 'Unknown';
        final isNew = !_foundDevices.contains(deviceName);
        if (isNew) _foundDevices.add(deviceName);
        setState(() {
          _feedbackSuccess = true;
          _feedbackMsg = isNew
              ? (isElectric
                  ? '⚡ Yes! That\'s a $deviceName!\n+1 Star! 🌟'
                  : '🌸 Beautiful! That\'s a $deviceName!\n+1 Star! 🌟')
              : '😊 Already found $deviceName!\nTry a different one!';
        });
        if (_foundCount >= _targetCount) {
          await Future.delayed(const Duration(milliseconds: 800));
          _showWinScreen();
        }
      } else {
        final seen = result['seen'] ?? 'something else';
        setState(() {
          _feedbackSuccess = false;
          _feedbackMsg = 'I see: $seen\n'
              '${isElectric ? "Point at an electric device! ⚡" : "Point at a plant or flower! 🌸"}';
        });
      }
    } catch (e) {
      debugPrint('Snap error: $e');
      setState(() {
        _feedbackSuccess = false;
        _feedbackMsg = 'Oops! Try again 😊';
      });
    }

    setState(() => _isProcessing = false);
  }

  void _showWinScreen() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => WinDialog(
        found: _foundDevices.toList(),
        isElectric: isElectric,
        onPlayAgain: () {
          Navigator.pop(context);
          setState(() {
            _foundDevices.clear();
            _feedbackMsg = null;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color =
        isElectric ? const Color(0xFF6C63FF) : const Color(0xFFE91E63);
    final icon = isElectric ? '⚡' : '🌸';

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera preview
          if (_isInitialised)
            Positioned.fill(child: CameraPreview(_controller))
          else
            const Center(
                child: CircularProgressIndicator(color: Colors.white)),

          // Top HUD
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 22),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Progress bar
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$icon $_foundCount / $_targetCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 100,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: _foundCount / _targetCount,
                              backgroundColor: Colors.white24,
                              valueColor: AlwaysStoppedAnimation(color),
                              minHeight: 8,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Found items chips
                  if (_foundDevices.isNotEmpty)
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: _foundDevices
                          .map(
                            (d) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1DE9B6)
                                    .withOpacity(0.85),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '✅ $d',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF004D40),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                ],
              ),
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 48),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_feedbackMsg != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: _feedbackSuccess
                            ? const Color(0xFF1DE9B6).withOpacity(0.9)
                            : Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _feedbackMsg!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _feedbackSuccess
                              ? const Color(0xFF004D40)
                              : const Color(0xFF4527A0),
                        ),
                      ),
                    ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.2),
                  const SizedBox(height: 16),
                  // Snap button
                  GestureDetector(
                    onTap: _snapAndIdentify,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isProcessing ? Colors.white38 : color,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          if (!_isProcessing)
                            BoxShadow(
                              color: color.withOpacity(0.6),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                        ],
                      ),
                      child: _isProcessing
                          ? const CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 3)
                          : const Icon(Icons.camera_alt,
                              color: Colors.white, size: 36),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isProcessing ? 'Identifying... 🔍' : 'Tap to snap! $icon',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WinDialog extends StatelessWidget {
  final List<String> found;
  final bool isElectric;
  final VoidCallback onPlayAgain;

  const WinDialog({
    super.key,
    required this.found,
    required this.isElectric,
    required this.onPlayAgain,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFB3E5FC), Color(0xFFF9FBE7)],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isElectric ? '⚡' : '🌸',
              style: const TextStyle(fontSize: 60),
            ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
            const SizedBox(height: 8),
            Text(
              isElectric ? 'Electric Superstar! ⚡' : 'Nature Superstar! 🌿',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Color(0xFFE91E63),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'You found ${found.length} '
              '${isElectric ? "electrical devices" : "plants & flowers"}!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF5C6BC0),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: found
                  .map(
                    (d) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C63FF).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: const Color(0xFF6C63FF), width: 1.5),
                      ),
                      child: Text(
                        d,
                        style: const TextStyle(
                          color: Color(0xFF4527A0),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () =>
                      Navigator.popUntil(context, (r) => r.isFirst),
                  child: const Text('Home 🏠'),
                ),
                ElevatedButton(
                  onPressed: onPlayAgain,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE91E63),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Play Again! 🔄',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}