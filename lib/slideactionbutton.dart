// import 'package:flutter/material.dart';
//
// class SlideActionBtn extends StatefulWidget {
//   final VoidCallback onSubmit;
//   const SlideActionBtn({super.key, required this.onSubmit});
//
//   @override
//   State<SlideActionBtn> createState() => _SlideActionBtnState();
// }
//
// class _SlideActionBtnState extends State<SlideActionBtn> {
//   double _position = 0.0;
//   double _maxWidth = 0.0;
//   final double _buttonSize = 54.0; // Size of the white circle
//   final double _padding = 8.0;     // Padding inside the black pill
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         _maxWidth = constraints.maxWidth - _buttonSize - (_padding * 2);
//
//         return Container(
//           height: 70,
//           decoration: BoxDecoration(
//             color: Colors.black,
//             borderRadius: BorderRadius.circular(40),
//           ),
//           child: Stack(
//             children: [
//               // 1. Text in the background
//               const Center(
//                 child: Padding(
//                   padding: EdgeInsets.only(left: 30.0),
//                   child: Text(
//                     "Slide to Next >>",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//
//               // 2. The Sliding Knob
//               Positioned(
//                 left: _padding + _position,
//                 top: _padding,
//                 bottom: _padding,
//                 child: GestureDetector(
//                   onHorizontalDragUpdate: (details) {
//                     setState(() {
//                       // Move the button based on drag, clamping it inside the container
//                       double newPos = _position + details.delta.dx;
//                       _position = newPos.clamp(0.0, _maxWidth);
//                     });
//                   },
//                   onHorizontalDragEnd: (details) {
//                     // Check if dragged more than 70% of the way
//                     if (_position > _maxWidth * 0.7) {
//                       // Snap to end
//                       setState(() {
//                         _position = _maxWidth;
//                       });
//                       // Trigger the navigation
//                       widget.onSubmit();
//                     } else {
//                       // Snap back to start (cancel action)
//                       setState(() {
//                         _position = 0.0;
//                       });
//                     }
//                   },
//                   child: Container(
//                     width: _buttonSize,
//                     height: _buttonSize,
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.arrow_forward,
//                       color: Colors.black,
//                       size: 28,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
//
// class SlideActionBtn extends StatefulWidget {
//   final VoidCallback onSubmit;
//   const SlideActionBtn({super.key, required this.onSubmit});
//
//   @override
//   State<SlideActionBtn> createState() => _SlideActionBtnState();
// }
//
// class _SlideActionBtnState extends State<SlideActionBtn> {
//   double _position = 0.0;
//   double _maxWidth = 0.0;
//   final double _buttonSize = 54.0;
//   final double _padding = 8.0;
//
//   // New variable to track success state
//   bool _isCompleted = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         _maxWidth = constraints.maxWidth - _buttonSize - (_padding * 2);
//
//         return Container(
//           height: 70,
//           decoration: BoxDecoration(
//             color: Colors.black,
//             borderRadius: BorderRadius.circular(40),
//           ),
//           child: Stack(
//             children: [
//               // 1. Text in the background
//               const Center(
//                 child: Padding(
//                   padding: EdgeInsets.only(left: 30.0),
//                   child: Text(
//                     "Slide to Next >>",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//
//               // 2. The Sliding Knob
//               Positioned(
//                 left: _padding + _position,
//                 top: _padding,
//                 bottom: _padding,
//                 child: GestureDetector(
//                   onHorizontalDragUpdate: (details) {
//                     // Only allow dragging if not already completed
//                     if (!_isCompleted) {
//                       setState(() {
//                         double newPos = _position + details.delta.dx;
//                         _position = newPos.clamp(0.0, _maxWidth);
//                       });
//                     }
//                   },
//                   onHorizontalDragEnd: (details) {
//                     if (_isCompleted) return;
//
//                     // Check if dragged more than 70%
//                     if (_position > _maxWidth * 0.7) {
//                       setState(() {
//                         _position = _maxWidth; // Snap to end
//                         _isCompleted = true;   // Turn Green
//                       });
//
//                       // Trigger navigation
//                       widget.onSubmit();
//                     } else {
//                       // Snap back to start
//                       setState(() {
//                         _position = 0.0;
//                         _isCompleted = false;
//                       });
//                     }
//                   },
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 200),
//                     width: _buttonSize,
//                     height: _buttonSize,
//                     decoration: BoxDecoration(
//                       // CHANGE COLOR HERE based on state
//                       color: _isCompleted ? Colors.green : Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       _isCompleted ? Icons.check : Icons.arrow_forward, // Change Icon to Checkmark
//                       // Change Icon color for better contrast
//                       color: _isCompleted ? Colors.white : Colors.black,
//                       size: 28,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
//
// class SlideActionBtn extends StatefulWidget {
//   final VoidCallback onSubmit;
//   const SlideActionBtn({super.key, required this.onSubmit});
//
//   @override
//   State<SlideActionBtn> createState() => _SlideActionBtnState();
// }
//
// class _SlideActionBtnState extends State<SlideActionBtn> {
//   double _position = 0.0;
//   double _maxWidth = 0.0;
//   final double _buttonSize = 54.0;
//   final double _padding = 8.0;
//
//   bool _isCompleted = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         _maxWidth = constraints.maxWidth - _buttonSize - (_padding * 2);
//
//         return AnimatedContainer(
//           // 1. ADDED: Duration for smooth background color change
//           duration: const Duration(milliseconds: 300),
//           height: 70,
//           decoration: BoxDecoration(
//             // 2. CHANGED: Background turns Green when completed
//             color: _isCompleted ? Colors.green : Colors.black,
//             borderRadius: BorderRadius.circular(40),
//           ),
//           child: Stack(
//             children: [
//               // Background Text
//               Center(
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 30.0),
//                   child: _isCompleted
//           ? const Text(
//           "Completed",
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.w500,
//           ),
//         )
//             : const ShimmerText(
//         text: "Slide to Next >>", // This text will now shimmer/flow
//         ),
//                 ),
//               ),
//
//               // The Sliding Knob
//               Positioned(
//                 left: _padding + _position,
//                 top: _padding,
//                 bottom: _padding,
//                 child: GestureDetector(
//                   onHorizontalDragUpdate: (details) {
//                     if (!_isCompleted) {
//                       setState(() {
//                         double newPos = _position + details.delta.dx;
//                         _position = newPos.clamp(0.0, _maxWidth);
//                       });
//                     }
//                   },
//                   onHorizontalDragEnd: (details) {
//                     if (_isCompleted) return;
//
//                     if (_position > _maxWidth * 0.7) {
//                       setState(() {
//                         _position = _maxWidth;
//                         _isCompleted = true; // Locks the button
//                       });
//                       widget.onSubmit();
//                     } else {
//                       setState(() {
//                         _position = 0.0;
//                         _isCompleted = false;
//                       });
//                     }
//                   },
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 300),
//                     width: _buttonSize,
//                     height: _buttonSize,
//                     decoration: BoxDecoration(
//                       // 3. CHANGED: Knob also turns Green to blend in (or keep White if you prefer contrast)
//                       // If you want the knob to disappear into the bar, use Colors.green
//                       // If you want the knob to stay visible, use Colors.white
//                       color: _isCompleted ? Colors.white : Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       _isCompleted ? Icons.check : Icons.arrow_forward,
//                       // 4. CHANGED: Icon becomes Green to match the theme
//                       color: _isCompleted ? Colors.green : Colors.black,
//                       size: 28,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
// class ShimmerText extends StatefulWidget {
//   final String text;
//   const ShimmerText({super.key, required this.text});
//
//   @override
//   State<ShimmerText> createState() => _ShimmerTextState();
// }
//
// class _ShimmerTextState extends State<ShimmerText> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2), // Speed of the water/light flow
//     )..repeat();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (context, child) {
//         return ShaderMask(
//           blendMode: BlendMode.srcIn,
//           shaderCallback: (bounds) {
//             return LinearGradient(
//               colors: const [
//                 Colors.grey,    // Darker part of text
//                 Colors.white,   // The "Water/Light" shine part
//                 Colors.grey,    // Darker part of text
//               ],
//               stops: const [0.1, 0.5, 0.9],
//               begin: Alignment(-1.0 + (_controller.value * 3), 0.0), // Moves the gradient
//               end: Alignment(1.0 + (_controller.value * 3), 0.0),
//               tileMode: TileMode.clamp,
//             ).createShader(bounds);
//           },
//           child: Text(
//             widget.text,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
//
// class SlideActionBtn extends StatefulWidget {
//   final VoidCallback onSubmit;
//   const SlideActionBtn({super.key, required this.onSubmit});
//
//   @override
//   State<SlideActionBtn> createState() => _SlideActionBtnState();
// }
//
// class _SlideActionBtnState extends State<SlideActionBtn> with TickerProviderStateMixin {
//   // Animation Controllers
//   late AnimationController _gradientController;
//
//   // Slider State
//   double _position = 0.0;
//   double _maxWidth = 0.0;
//   final double _buttonSize = 54.0;
//   final double _padding = 8.0;
//   bool _isCompleted = false;
//
//   @override
//   void initState() {
//     super.initState();
//     // Setup the "Water Flow" animation
//     _gradientController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 3),
//     )..repeat(reverse: true); // Reverses to make it look like a wave moving back and forth
//   }
//
//   @override
//   void dispose() {
//     _gradientController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         _maxWidth = constraints.maxWidth - _buttonSize - (_padding * 2);
//
//         return AnimatedBuilder(
//           animation: _gradientController,
//           builder: (context, child) {
//             return Container(
//               height: 70,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(40),
//                 // --- THE WATER EFFECT IS HERE ---
//                 // If completed: Solid Green
//                 // If idle: Animated "Deep Water" Gradient
//                 color: _isCompleted ? Colors.green : null,
//                 gradient: _isCompleted
//                     ? null
//                     : LinearGradient(
//                   colors: const [
//                     Color(0xFF000000), // Pure Black
//                     Color(0xFF2C3E50), // Dark Blue-Grey (Watery)
//                     Color(0xFF000000), // Pure Black
//                   ],
//                   // Move the gradient points to create "flow"
//                   begin: Alignment(-1.0 + (_gradientController.value), 0.0),
//                   end: Alignment(1.0 + (_gradientController.value), 0.0),
//                   tileMode: TileMode.mirror,
//                 ),
//                 boxShadow: _isCompleted
//                     ? []
//                     : [
//                   // Subtle glow to make it look like "New iOS"
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.3),
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   )
//                 ],
//               ),
//               child: Stack(
//                 children: [
//                   // 1. Shimmer Text (The "Water" text effect we added before)
//                   Center(
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 30.0),
//                       child: _isCompleted
//                           ? const Text(
//                         "Completed",
//                         style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
//                       )
//                           : const ShimmerText(text: "Slide to Next >>"),
//                     ),
//                   ),
//
//                   // 2. The Slider Knob
//                   Positioned(
//                     left: _padding + _position,
//                     top: _padding,
//                     bottom: _padding,
//                     child: GestureDetector(
//                       onHorizontalDragUpdate: (details) {
//                         if (!_isCompleted) {
//                           setState(() {
//                             double newPos = _position + details.delta.dx;
//                             _position = newPos.clamp(0.0, _maxWidth);
//                           });
//                         }
//                       },
//                       onHorizontalDragEnd: (details) {
//                         if (_isCompleted) return;
//
//                         if (_position > _maxWidth * 0.7) {
//                           setState(() {
//                             _position = _maxWidth;
//                             _isCompleted = true;
//                           });
//                           widget.onSubmit();
//                         } else {
//                           setState(() {
//                             _position = 0.0;
//                             _isCompleted = false;
//                           });
//                         }
//                       },
//                       child: AnimatedContainer(
//                         duration: const Duration(milliseconds: 300),
//                         width: _buttonSize,
//                         height: _buttonSize,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 6,
//                               spreadRadius: 1,
//                             )
//                           ],
//                         ),
//                         child: Icon(
//                           _isCompleted ? Icons.check : Icons.arrow_forward,
//                           color: _isCompleted ? Colors.green : Colors.black,
//                           size: 28,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
// // (Keep your ShimmerText class from the previous step here)
// class ShimmerText extends StatefulWidget {
//   final String text;
//   const ShimmerText({super.key, required this.text});
//
//   @override
//   State<ShimmerText> createState() => _ShimmerTextState();
// }
//
// class _ShimmerTextState extends State<ShimmerText> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (context, child) {
//         return ShaderMask(
//           blendMode: BlendMode.srcIn,
//           shaderCallback: (bounds) {
//             return LinearGradient(
//               colors: const [Colors.grey, Colors.white, Colors.grey],
//               stops: const [0.1, 0.5, 0.9],
//               begin: Alignment(-1.0 + (_controller.value * 3), 0.0),
//               end: Alignment(1.0 + (_controller.value * 3), 0.0),
//               tileMode: TileMode.clamp,
//             ).createShader(bounds);
//           },
//           child: Text(widget.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
//         );
//       },
//     );
//   }
// }

import 'dart:ui'; // <--- 1. ADDED THIS IMPORT for the Blur effect
import 'package:flutter/material.dart';

class SlideActionBtn extends StatefulWidget {
  final VoidCallback onSubmit;
  const SlideActionBtn({super.key, required this.onSubmit});

  @override
  State<SlideActionBtn> createState() => _SlideActionBtnState();
}

class _SlideActionBtnState extends State<SlideActionBtn> with TickerProviderStateMixin {
  // Animation Controllers
  late AnimationController _gradientController;

  // Slider State
  double _position = 0.0;
  double _maxWidth = 0.0;
  final double _buttonSize = 54.0;
  final double _padding = 8.0;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    // Keeps your existing animation logic
    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _gradientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _maxWidth = constraints.maxWidth - _buttonSize - (_padding * 2);

        // 2. WRAPPED in ClipRRect & BackdropFilter for the "Frosted" look
        return ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // The Blur Strength
            child: AnimatedBuilder(
              animation: _gradientController,
              builder: (context, child) {
                return Container(
                  height: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    // If completed: Green. If idle: Glassy White.
                    color: _isCompleted
                        ? Colors.green.withOpacity(0.8)
                        : Colors.white.withOpacity(0.2), // Semi-transparent base

                    // 3. UPDATED GRADIENT: From Black/Blue -> White/Clear (Glass Shine)
                    gradient: _isCompleted
                        ? null
                        : LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0.3), // The shine line
                        Colors.white.withOpacity(0.1),
                      ],
                      begin: Alignment(-1.0 + (_gradientController.value), -1.0),
                      end: Alignment(1.0 + (_gradientController.value), 1.0),
                      tileMode: TileMode.mirror,
                    ),

                    // Added Border for the "Cut Glass" look
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Shimmer Text
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 30.0),
                          child: _isCompleted
                              ? const Text(
                            "Completed",
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
                          )
                              : const ShimmerText(text: "Slide to Next >>"),
                        ),
                      ),

                      // The Slider Knob
                      Positioned(
                        left: _padding + _position,
                        top: _padding,
                        bottom: _padding,
                        child: GestureDetector(
                          onHorizontalDragUpdate: (details) {
                            if (!_isCompleted) {
                              setState(() {
                                double newPos = _position + details.delta.dx;
                                _position = newPos.clamp(0.0, _maxWidth);
                              });
                            }
                          },
                          onHorizontalDragEnd: (details) {
                            if (_isCompleted) return;

                            if (_position > _maxWidth * 0.7) {
                              setState(() {
                                _position = _maxWidth;
                                _isCompleted = true;
                              });
                              widget.onSubmit();
                            } else {
                              setState(() {
                                _position = 0.0;
                                _isCompleted = false;
                              });
                            }
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: _buttonSize,
                            height: _buttonSize,
                            decoration: BoxDecoration(
                              // Knob is Solid Black for high contrast on Glass
                              color: Colors.black,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                )
                              ],
                            ),
                            child: Icon(
                              _isCompleted ? Icons.check : Icons.arrow_forward,
                              color: Colors.white, // White Icon
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class ShimmerText extends StatefulWidget {
  final String text;
  const ShimmerText({super.key, required this.text});

  @override
  State<ShimmerText> createState() => _ShimmerTextState();
}

class _ShimmerTextState extends State<ShimmerText> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) {
            // 4. UPDATED SHIMMER COLORS: Darker colors so it shows up on light glass
            return LinearGradient(
              colors: const [Colors.black54, Colors.black, Colors.black54],
              stops: const [0.1, 0.5, 0.9],
              begin: Alignment(-1.0 + (_controller.value * 3), 0.0),
              end: Alignment(1.0 + (_controller.value * 3), 0.0),
              tileMode: TileMode.clamp,
            ).createShader(bounds);
          },
          child: Text(widget.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        );
      },
    );
  }
}