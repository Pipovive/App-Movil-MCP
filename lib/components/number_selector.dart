import 'package:flutter/material.dart';
import 'package:imc_flutter/core/app_color.dart';
import 'package:imc_flutter/core/text_styles.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final VoidCallback  onAdd;
  final VoidCallback onRemove;
  final int value;
  const NumberSelector({
    super.key,
    required this.title,
    required this.onAdd,
    required this.value,
    required this.onRemove,
  });

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.backgroundComponent,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),

      child: Column(
        children: [
          Text(widget.title, style: TextStyles.bodyText),
          Text(widget.value.toStringAsFixed(0), style: TextStyles.titleText),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(
                onPressed: widget.onRemove,
                shape: CircleBorder(),
                backgroundColor: AppColor.primary,
                child: Icon(Icons.remove, color: Colors.white),
              ),
              SizedBox(width: 16),
              FloatingActionButton(
                onPressed: widget.onAdd,
                shape: CircleBorder(),
                backgroundColor: AppColor.primary,
                child: Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
