import 'package:flutter/material.dart';

import '../models/emission.dart';
import '../controllers/emission_controller.dart';
import 'grille_emissions.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final EmissionController _controller = EmissionController();

  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller.loadEmissions();
  }

  void _ouvrirDetail(Emission emission) {
    final emissionSelectionnee = _controller.onEmissionSelected(emission);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(
          emission: emissionSelectionnee,
          diffusions: _controller.generateDiffusions(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Émissions de streaming'),
        centerTitle: true,
      ),
      body: _selectedIndex == 0
          ? GrilleEmissions(
              emissions: _controller.getEmissions(),
              onEmissionSelected: _ouvrirDetail,
            )
          : Center(
              child: Text(
                _selectedIndex == 1 ? 'Page Recherche' : 'Page Profil',
                style: const TextStyle(fontSize: 22),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
