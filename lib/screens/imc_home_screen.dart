import 'package:flutter/material.dart';
import 'package:imc_flutter/components/gender_selector.dart';
import 'package:imc_flutter/components/height_slider.dart';
import 'package:imc_flutter/components/number_selector.dart';
import 'package:imc_flutter/core/app_color.dart';
import 'package:imc_flutter/core/text_styles.dart';
import 'package:imc_flutter/screens/imc_calculator_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int age = 22;
  int weight = 80;
  double height = 170;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(),
        HeightSlider(
          value: height,
          onChanged: (newHeight) {
            setState(() {
              height = newHeight;
            });
          },
        ),

        Row(
          children: [
            Expanded(
              child: NumberSelector(
                title: "PESO",
                value: weight,
                onAdd: () {
                  setState(() {
                    weight++;
                  }); 
                },
                onRemove: () {
                  setState(() {
                    weight--;
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: NumberSelector(
                title: "EDAD",
                value: age,
                onAdd: () {
                  setState(() {
                    age++;
                  });
                },
                onRemove: () {
                  setState(() {
                    age--;
                  });
                },
              ),
            ),
          ],
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ImcCalculatorScreen(
                      finalHeight: height,
                      finalWeight: weight, 
                    ),
                  ),
                );
              },
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(AppColor.primary),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              child: Text("Calcular Datos", style: TextStyles.bodyText),
            ),
          ),
        ),
      ],
    );
  }
}
