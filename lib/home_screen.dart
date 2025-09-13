import 'dart:developer';

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  bool forwards = true;

  late Animation<double> sizeTween;
  late Animation<double> opacityTween;
  late Animation<Color?> colorTween;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,

      duration: Duration(seconds: 2),
    );

    sizeTween = Tween<double>(
      begin: 100,
      end: 200,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.bounceInOut));
    opacityTween = Tween<double>(begin: .5, end: 1).animate(controller);
    colorTween = ColorTween(
      begin: Colors.green,
      end: Colors.blue,
    ).animate(controller);

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        forwards = false;
      } else if (status == AnimationStatus.dismissed) {
        forwards = true;
      }
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          log(controller.status.name.toString());
          log(forwards.toString());
          // if (forwards) {
          //   controller.forward();
          // } else {
          //   controller.reverse();
          // }

          controller.forward();
        },
      ),
      appBar: AppBar(title: const Text('MyApp Home')),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, child) => Center(
          child: Opacity(
            opacity: opacityTween.value,
            child: Container(
              height: sizeTween.value,
              width: sizeTween.value,
              color: colorTween.value,
            ),
          ),
        ),
      ),
    );
  }
}
