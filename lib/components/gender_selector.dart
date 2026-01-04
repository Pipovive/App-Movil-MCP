import 'package:flutter/material.dart';
import 'package:imc_flutter/core/app_color.dart';
import 'package:imc_flutter/core/text_styles.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? selecterGender;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //MAN
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selecterGender = "Hombre";
              });
            },
            onDoubleTap: () {
              setState(() {
                selecterGender = "";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                top: 16,
                right: 8,
                bottom: 16,
                left: 16,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: selecterGender == "Hombre"
                      ? AppColor.backgroundComponentSelection
                      : AppColor.backgroundComponent,
                  borderRadius: BorderRadius.circular(16)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Image.asset("assets/images/male.png", height: 100),
                      SizedBox(height: 10),
                      Text("Hombre".toUpperCase(), style: TextStyles.bodyText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        //WOMAN
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selecterGender = "Mujer";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                top: 16,
                right: 16,
                bottom: 16,
                left: 8,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: selecterGender == "Mujer"
                      ? AppColor.backgroundComponentSelection
                      : AppColor.backgroundComponent,
                  borderRadius: BorderRadius.circular(16)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Image.asset("assets/images/female.png", height: 100),
                      SizedBox(height: 10),
                      Text("Mujer".toUpperCase(), style: TextStyles.bodyText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
