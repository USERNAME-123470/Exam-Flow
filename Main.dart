import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ExamFlowApp());
}

class ExamFlowApp extends StatelessWidget {
  const ExamFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ExamFlow Premium',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFED1D3F3), // Bleu professionnel
          primary: const Color(0xFF0F4C81),
          secondary: const Color(0xFF1679AB),
          background: const Color(0xFFF4F7F6),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Variables d'état pour l'XP et les Badges
  int _xp = 0;
  int _level = 1;
  bool _hasDebutantBadge = true;
  bool _hasAdmisBadge = false;
  bool _hasMentalSolideBadge = false;
  bool _hasMasterBadge = false;

  String _coachMessage = "Bienvenue sur ExamFlow. Prêt à suivre tes résultats ?";

  // Fonction pour ouvrir les liens officiels
  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Impossible d\'ouvrir le lien : $urlString')),
        );
      }
    }
  }

  // Logique du Coach IA et gain d'XP
  void _processResult(bool isAdmis) {
    setState(() {
      if (isAdmis) {
        _xp += 50;
        _hasAdmisBadge = true;
        _coachMessage = "Félicitations ! Ton travail acharné a payé. Ce n'est que le début d'une grande aventure ! 🚀";
      } else {
        _xp += 20;
        _hasMentalSolideBadge = true;
        _coachMessage = "Un échec n'est qu'une étape vers la réussite. Ton mental est solide, ne lâche rien ! 🧠";
      }

      // Calcul des niveaux (Chaque 100 XP = 1 Niveau)
      _level = (_xp ~/ 100) + 1;

      // Badge Master si niveau élevé (Niveau 2+)
      if (_level >= 2) {
        _hasMasterBadge = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text(
          'ExamFlow Premium',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- SECTION NIVEAU & XP ---
            Card(
              elevation: 0,
              color: theme.colorScheme.primaryContainer.withOpacity(0.4),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.between,
                      children: [
                        Text(
                          'Niveau $_level',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        Text(
                          '$_xp XP',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: (_xp % 100) / 100,
                      backgroundColor: Colors.grey[300],
                      color: theme.colorScheme.primary,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // --- SECTION BADGES ---
            const Text(
              'Mes Badges',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: [
                if (_hasDebutantBadge)
                  const FilterChip(
                    label: Text('🚀 Débutant'),
                    onSelected: null,
                    selected: true,
                  ),
                if (_hasAdmisBadge)
                  const FilterChip(
                    label: Text('🏅 Admis'),
                    onSelected: null,
                    selected: true,
                  ),
                if (_hasMentalSolideBadge)
                  const FilterChip(
                    label: Text('🧠 Mental solide'),
                    onSelected: null,
                    selected: true,
                  ),
                if (_hasMasterBadge)
                  const FilterChip(
                    label: Text('👑 Niveau Master'),
                    onSelected: null,
                    selected: true,
                  ),
              ],
            ),
            const SizedBox(height: 24),

            // --- SECTION ACCÈS OFFICIELS ---
            const Text(
              'Portails Officiels',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: theme.colorScheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: theme.colorScheme.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.school),
                    label: const Text('Cyclades', style: TextStyle(fontWeight: FontWeight.bold)),
                    onPressed: () => _launchUrl('https://cyclades.education.gouv.fr'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.login),
                    label: const Text('ÉduConnect', style: TextStyle(fontWeight: FontWeight.bold)),
                    onPressed: () => _launchUrl('https://educonnect.education.gouv.fr'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // --- SECTION SIMULATEUR IA COACH ---
            Card(
              elevation: 4,
              shadowColor: Colors.black12,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.psychology, color: theme.colorScheme.primary, size: 32),
                        const SizedBox(width: 8),
                        const Text(
                          'IA Coach Premium',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      _coachMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.redAccent,
                              side: const BorderSide(color: Colors.redAccent),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () => _processResult(false),
                            child: const Text('Non admis'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () => _processResult(true),
                            child: const Text('Admis !', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
