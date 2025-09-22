// import 'package:flutter/material.dart';
// import 'dart:math' as math;
// class AnimationView extends StatefulWidget {
//   const AnimationView({super.key});

//   @override
//   State<AnimationView> createState() => _AnimationViewState();
// }

// class _AnimationViewState extends State<AnimationView> with TickerProviderStateMixin {
//    // ignore: unused_field
//    AnimationController _controller = AnimationController(duration: Duration(), vsync: this,)..repeat();
//     @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//            AnimatedBuilder(
//             child: FlutterLogo(size: 100,),
//             animation: _controller, builder: (BuildContext context , Widget? child){
//               return Transform.rotate(angle: _controller.value*2.0*math.pi);
//             })
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class RotationBuilder extends StatefulWidget {
  const RotationBuilder({super.key});

  @override
  State<RotationBuilder> createState() => _RotationBuilderState();
}

class _RotationBuilderState extends State<RotationBuilder> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}