
import 'package:flutter/material.dart';

import '../models/emission.dart';
import '../models/diffusion.dart';

class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(emission.nom),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(
              tag: 'emission-${emission.id}',
              child: Image.asset(
                emission.image,
                height: 230,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 230,
                    child: Icon(Icons.radio, size: 80),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emission.nom,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    emission.chaine,
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Liste des diffusions',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...diffusions.map(
                    (diffusion) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.radio),
                        title: Text(diffusion.nom),
                        subtitle: Text(
                          '${diffusion.date.day}/'
                          '${diffusion.date.month}/'
                          '${diffusion.date.year} - '
                          '${diffusion.duree} minutes',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.volume_up),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
