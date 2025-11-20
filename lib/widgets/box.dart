import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/border_radius_provider.dart';

class Box extends StatelessWidget {
  const Box({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BorderRadiusProvider>(
      builder: (context, radius, child) {
        return Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius.TL),
              topRight: Radius.circular(radius.TR),
              bottomLeft: Radius.circular(radius.BL),
              bottomRight: Radius.circular(radius.BR),
            ),
          ),
        );
      },
    );
  }
}