import 'package:flutter/material.dart';
import 'package:imc_flutter/core/app_color.dart';
import 'package:imc_flutter/core/text_styles.dart';
import 'package:imc_flutter/main.dart';

class ImcCalculatorScreen extends StatelessWidget {
  final double finalHeight;
  final int finalWeight;

  const ImcCalculatorScreen({
    super.key,
    required this.finalHeight,
    required this.finalWeight,
  });

  @override
  Widget build(BuildContext context) {
    double heightToM = finalHeight / 100;
    double imcResult = finalWeight / (heightToM * heightToM);
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        title: Text("Resultado"),
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Text("Tu Resultado", style: TextStyles.titleText),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.backgroundComponent,
                  borderRadius: BorderRadius.circular(16),
                ),
                width: double.infinity,
                height: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "data",
                      style: TextStyle(
                        color: imcColors(imcResult),
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                      ),
                    ),
                    Text(
                      imcResult.toStringAsFixed(2),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 76,
                      ),
                    ),
                    Text(
                      getDescription(imcResult),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 60,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MainApp()),
                  );
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(AppColor.primary),
                  shape: WidgetStateProperty.all(
                    ContinuousRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                child: Text("Finalizar", style: TextStyles.bodyText),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color? imcColors(double imcResult) {
    return switch (imcResult) {
      < 18.5 => Colors.blueAccent,
      < 24.9 => Colors.green,
      < 29.99 => Colors.amberAccent,
      _ => Colors.redAccent,
    };
  }

  String getDescription(double imcResult) {
    return switch (imcResult) {
      < 18.5 => "Peso bajo - Considera consultar con un nutricionista",
      < 25.0 => "Peso normal - ¡Excelente! Mantén tu estilo de vida",
      < 30.0 => "Sobrepeso - Considera hacer más ejercicio",
      _ => "Obesidad - Te recomendamos consultar con un profesional",
    };
  }
}
