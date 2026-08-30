import 'package:calculator/mvc/theme_provider.dart';
import 'package:calculator/widgets/custom_button.dart';
import 'package:calculator/widgets/custom_result_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Consumer<ThemeProvider>(
      builder: (BuildContext context, ThemeProvider value, Widget? child) {
        return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(flex: 4, child: CustomResultView()),
              Expanded(
                flex: 6,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(height: 10,),
                        CustomButton(value: "AC", color: colorScheme.primary,backcolor: colorScheme.secondary
                        ),
                        CustomButton(value: "7",backcolor: colorScheme.secondary,color: colorScheme.tertiary,
                        ),
                        CustomButton(value: "4",backcolor: colorScheme.secondary,color: colorScheme.tertiary
                        ),
                        CustomButton(value: "1",backcolor: colorScheme.secondary,color: colorScheme.tertiary
                        ),
                        CustomButton(value: "%",color: colorScheme.primary,backcolor: colorScheme.secondary
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(height: 10,),
                        CustomButton(value: "/",color: colorScheme.primary,backcolor: colorScheme.secondary),
                        CustomButton(value: "8",backcolor: colorScheme.secondary,color: colorScheme.tertiary),
                        CustomButton(value: "5",backcolor: colorScheme.secondary,color: colorScheme.tertiary),
                        CustomButton(value: "2",backcolor: colorScheme.secondary,color: colorScheme.tertiary),
                        CustomButton(value: "0",backcolor: colorScheme.secondary,color: colorScheme.tertiary),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(height: 10,),
                        CustomButton(value: "X",color: colorScheme.primary,backcolor: colorScheme.secondary),
                        CustomButton(value: "9",backcolor: colorScheme.secondary,color: colorScheme.tertiary),
                        CustomButton(value: "6",backcolor: colorScheme.secondary,color: colorScheme.tertiary),
                        CustomButton(value: "3",backcolor: colorScheme.secondary,color: colorScheme.tertiary),
                        CustomButton(value: ".",backcolor: colorScheme.secondary,color: colorScheme.primary),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(height: 10,),
                        CustomButton(value: "<-",color: colorScheme.primary,backcolor: colorScheme.secondary),
                        CustomButton(value: "-",color: colorScheme.primary,backcolor: colorScheme.secondary),
                        CustomButton(value: "+",color: colorScheme.primary,backcolor: colorScheme.secondary),
                        CustomButton(value:"=",height: 130,backcolor:colorScheme.primary,color: Colors.white,),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

      ),
    );
  }
  );
}
}
