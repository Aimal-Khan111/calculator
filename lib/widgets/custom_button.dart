import 'package:calculator/mvc/button_provider.dart';
import 'package:calculator/mvc/result_value_provider.dart';
import 'package:calculator/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomButton extends StatelessWidget {
  final double? height;
  final String value;
  final Color? color;
  final Color? backcolor;

  const CustomButton({
    super.key,
    this.height,
    required this.value,
    this.color,
    this.backcolor,
  });

  @override
  Widget build(BuildContext context) {
    final resultValue =
    Provider.of<ResultValueProvider>(context, listen: false);

    return GestureDetector(
      onTapDown: (_) {
        context.read<ButtonProvider>().pressButton(value);

        // AC
        if (value == 'AC') {
          resultValue.setDetailView = '';
          resultValue.setResultView = '';
          return;
        }

        // Backspace
        if (value == '<-') {
          if (resultValue.getDetailView.isNotEmpty) {
            resultValue.setDetailView =
                resultValue.getDetailView.substring(
                  0,
                  resultValue.getDetailView.length - 1,
                );
          }
          return;
        }

        // Calculate
        if (value == '=') {
          resultValue.calculate();
          return;
        }

        // Add number/operator to detail view
        resultValue.setDetailView =
        '${resultValue.getDetailView}$value';
      },

      onTapUp: (_) {
        context.read<ButtonProvider>().releaseButton();
      },

      onTapCancel: () {
        context.read<ButtonProvider>().releaseButton();
      },

      child: Consumer<ButtonProvider>(
        builder: (
            BuildContext context,
            ButtonProvider provider,
            Widget? child,
            ) {
          return AnimatedContainer(
            alignment: Alignment.center,
            duration: const Duration(milliseconds: 300),
            height: height ?? 65,
            width: 65,
            decoration: BoxDecoration(
              color: backcolor ?? Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: provider.pressedButton == value
                  ? clickEffect()
                  : unClick(),
            ),
            child: CustomText(
              value: value,
              size: 40,
              color: color ?? Colors.black,
            ),
          );
        },
      ),
    );
  }
}

List<BoxShadow> unClick() {
  return [
    const BoxShadow(
      offset: Offset(3, 3),
      color: Colors.black26,
      blurRadius: 5,
      spreadRadius: 1,
    ),
    const BoxShadow(
      offset: Offset(-3, -3),
      color: Colors.white30,
      blurRadius: 5,
      spreadRadius: 1,
    ),
  ];
}

List<BoxShadow> clickEffect() {
  return [
    const BoxShadow(
      offset: Offset(0, 0),
      color: Colors.black26,
      blurRadius: 0,
      spreadRadius: 0,
    ),
    const BoxShadow(
      offset: Offset(0, 0),
      color: Colors.white30,
      blurRadius: 0,
      spreadRadius: 0,
    ),
  ];
}