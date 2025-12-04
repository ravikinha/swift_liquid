import 'package:flutter/cupertino.dart';
import 'package:swift_liquid/src/buttons/circle_button.dart';

class SCloseButton extends StatelessWidget {
  const SCloseButton({super.key, this.onPressed, double? size}) : size = size ?? 32;

  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SIconButton(icon: CupertinoIcons.xmark, size: size, onPressed: onPressed);
  }
}
