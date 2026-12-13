import 'dart:math';

import '../models/emission.dart';
import '../models/diffusion.dart';

class EmissionController {
  final List<Emission> _emissions = [];

  void loadEmissions() {
    _emissions.clear();

    _emissions.addAll([
      Emission(
        id: 1,
        nom: 'Que des news',
        chaine: 'Radio 4',
        image: 'assets/images/news.jpg',
      ),
      Emission(
        id: 2,
        nom: 'Fact Checking',
        chaine: 'Radio Info',
        image: 'assets/images/fact_checking.jpg',
      ),
      Emission(
        id: 3,
        nom: 'Musique du monde',
        chaine: 'Radio Music',
        image: 'assets/images/musique.jpg',
      ),
      Emission(
        id: 4,
        nom: 'Culture et société',
        chaine: 'Radio Culture',
        image: 'assets/images/culture.jpg',
      ),
    ]);
  }

  List<Emission> getEmissions() {
    return List.unmodifiable(_emissions);
  }

  Emission onEmissionSelected(Emission emission) {
    return emission;
  }

  List<Diffusion> generateDiffusions() {
    final random = Random();
    final diffusions = <Diffusion>[];

    final noms = [
      'Première diffusion',
      'Le journal du jour',
      'L’actualité en direct',
      'La grande émission',
      'Le rendez-vous du soir',
    ];

    for (int i = 0; i < 5; i++) {
      diffusions.add(
        Diffusion(
          nom: noms[i],
          date: DateTime.now().subtract(Duration(days: random.nextInt(30))),
          duree: 15 + random.nextInt(46),
        ),
      );
    }

    return diffusions;
  }
}
