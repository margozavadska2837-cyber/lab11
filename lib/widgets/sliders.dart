import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/border_radius_provider.dart';

class Sliders extends StatelessWidget {
  const Sliders({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = Provider.of<BorderRadiusProvider>(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildSlider(
                label: "TL",
                value: radius.TL,
                onChanged: radius.setTopLeft,
              ),
              _buildSlider(
                label: "BL",
                value: radius.BL,
                onChanged: radius.setBottomLeft,
              ),
            ],
          ),
        ),

        SizedBox(
            width: 20,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildSlider(
                label: "TR",
                value: radius.TR,
                onChanged: radius.setTopRight,
              ),
              _buildSlider(
                label: "BR",
                value: radius.BR,
                onChanged: radius.setBottomRight,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSlider({
    required String label,
    required double value,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("$label: ${value.toStringAsFixed(2)}",
            style: const TextStyle(
                fontSize: 15,
            fontWeight: FontWeight.bold,
            )
        ),
        Slider(
          value: value,
          min: 0,
          max: 100,
          onChanged: onChanged,
        ),
        const SizedBox(
            height: 20,
        ),
      ],
    );
  }
}