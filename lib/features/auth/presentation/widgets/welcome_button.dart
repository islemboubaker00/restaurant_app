import 'package:flutter/material.dart';

class WelcomeButton extends StatelessWidget {
  final String? buttonText;
  final Widget? onTap;
  final Color? color;
  final Color? textColor;
  const WelcomeButton(
      {super.key,
      required this.buttonText,
      required this.onTap,
      required this.color,
      required this.textColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (e) => onTap!));
        },
        child: Container(
          padding: const EdgeInsets.all(30.0),
          decoration: BoxDecoration(
              color: color!,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
              )),
          child: Text(
            buttonText!,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 25.0, fontWeight: FontWeight.w800, color: textColor!),
          ),
        ));
  }
}
