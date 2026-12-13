import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

import '../models/emission.dart';
import 'carte_emission.dart';

class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final Function(Emission) onEmissionSelected;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onEmissionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, contraintes) {
        return SizedBox(
          width: contraintes.maxWidth,
          child: ResponsiveGridList(
            desiredItemWidth: 150,
            minSpacing: 8,
            children: emissions.map((emission) {
              return CarteEmission(
                emission: emission,
                onTap: () => onEmissionSelected(emission),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
