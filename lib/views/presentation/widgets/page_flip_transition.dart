// lib/views/presentation/widgets/page_flip_transition.dart
import 'package:flutter/material.dart';
import 'dart:math' as math;

class PageFlipTransition extends PageRouteBuilder {
  final Widget page;
  
  PageFlipTransition({required this.page})
      : super(
          transitionDuration: const Duration(milliseconds: 800),
          reverseTransitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                final value = animation.value;
                
                // 3D page flip effect
                return Transform(
                  alignment: Alignment.centerLeft,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY(math.pi * value),
                  child: value < 0.5
                      ? child
                      : Transform(
                          alignment: Alignment.centerRight,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.001)
                            ..rotateY(math.pi),
                          child: child,
                        ),
                );
              },
              child: child,
            );
          },
        );
}

class AnimatedBuilder extends StatelessWidget {
  final Animation<double> animation;
  final Widget Function(BuildContext, Widget?) builder;
  final Widget? child;
  
  const AnimatedBuilder({
    super.key,
    required this.animation,
    required this.builder,
    this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: builder,
      child: child,
    );
  }
}