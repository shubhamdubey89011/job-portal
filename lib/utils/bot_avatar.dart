import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class BotAvatar extends StatelessWidget {
  final bool isTalking;

  const BotAvatar({required this.isTalking});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 45,
      child: isTalking
          ? Lottie.asset("assets/bot_talking.json")
          : Lottie.asset("assets/bot_idle.json"),
    );
  }
}
