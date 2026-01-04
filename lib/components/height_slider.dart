import 'package:flutter/material.dart';
import 'package:imc_flutter/core/app_color.dart';
import 'package:imc_flutter/core/text_styles.dart';

class HeightSlider extends StatelessWidget {  // ← Stateless
  final double value;
  final ValueChanged<double> onChanged;

  const HeightSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {  // ← build está aquí directamente
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("ALTURA", style: TextStyles.bodyText),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  "${value.round()}",  // ← Sin "widget."
                  style: TextStyles.titleText,
                ),
                const SizedBox(width: 4),
                Text("cm", style: TextStyles.bodyText)
              ],
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.white,
                inactiveTrackColor: const Color(0xFF8D8E98),
                thumbColor: AppColor.primary,
                overlayColor: AppColor.primary,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 15.0),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 30.0),
              ),
              child: Slider(
                value: value,  // ← Sin "widget."
                min: 100,
                max: 250,
                onChanged: onChanged,  // ← Simplificado
              ),
            ),
          ],
        ),
      ),
    );
  }
}