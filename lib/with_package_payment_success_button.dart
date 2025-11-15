import 'package:flutter/material.dart';
import 'package:holdable_button/holdable_button.dart';
import 'package:holdable_button/utils/utils.dart';

class MyHoldButton extends StatefulWidget {
  const MyHoldButton({super.key});

  @override
  State<MyHoldButton> createState() => _MyHoldButtonState();
}

class _MyHoldButtonState extends State<MyHoldButton> {
  double progress = 0.0;

  @override
  Widget build(BuildContext context) {
    return HoldableButton(
        duration: 2,
      loadingType: LoadingType.edgeLoading,
      buttonColor: Colors.black,
      loadingColor: Colors.red,
      radius: 75,
      hasVibrate: false,
      onConfirm: () {
        print("Confirmed!");
      },
      strokeWidth: 10,
      width: 150,
      height: 150,
      child: const Icon(Icons.send, color: Colors.white, size: 80),
    );
  }
}
