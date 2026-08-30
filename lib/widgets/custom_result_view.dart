import 'package:calculator/mvc/result_value_provider.dart';
import 'package:calculator/mvc/theme_provider.dart';
import 'package:calculator/widgets/custom_text.dart';
import 'package:day_night_themed_switcher/day_night_themed_switcher.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomResultView extends StatelessWidget {
  const CustomResultView({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            return DayNightSwitch(
              size: 40,
              onChange: (value) {
                themeProvider.toggleTheme();
              },
            );
          },
        ),

        const Spacer(),

        Container(
          height: 150,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colorScheme.secondary,
            boxShadow: const [
              BoxShadow(
                color: Colors.black38,
                offset: Offset(-3, -3),
                blurRadius: 8,
                blurStyle: BlurStyle.inner,
              ),
              BoxShadow(
                color: Colors.white70,
                offset: Offset(3, 3),
                blurRadius: 8,
                spreadRadius: -1,
                blurStyle: BlurStyle.inner,
              ),
            ],
          ),
          child: Consumer<ResultValueProvider>(
            builder: (context, resultValueProvider, child) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: CustomText(
                        value: resultValueProvider.getDetailView,
                        size: 30,
                        color: colorScheme.tertiary,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: CustomText(
                        value: resultValueProvider.getResultView,
                        size: 30,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}