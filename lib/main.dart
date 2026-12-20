import 'package:flutter/material.dart';
import 'data/ijambo_data.dart';

void main() {
  runApp(const IjamboApp());
}

class IjamboProposal {
  final String problem;
  final String solution;

  const IjamboProposal({
    required this.problem,
    required this.solution,
  });
}

class IjamboApp extends StatefulWidget {
  const IjamboApp({super.key});

  @override
  State<IjamboApp> createState() => _IjamboAppState();
}

class _IjamboAppState extends State<IjamboApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<IjamboProposal> _proposals = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Ijambo Ry'Umugore",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A1B9A),
          primary: const Color(0xFF6A1B9A),
          secondary: const Color(0xFF00695C),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F4FA),
      ),
      home: !_entered
          ? IjamboWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : IjamboMainShell(
              isKirundi: _isKirundi,
              proposals: _proposals,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddProposal: (problem, solution) {
                setState(() {
                  _proposals.insert(
                    0,
                    IjamboProposal(problem: problem, solution: solution),
                  );
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class IjamboWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const IjamboWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4A148C), Color(0xFF8E24AA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "IJAMBO RY'UMUGORE",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Ijambo rya buri mugore rifise agaciro. Uburongozi bwa buri mugore bwubaka ikibano cacu. »'
                        : '« La voix de chaque femme compte. Le leadership de chaque femme construit notre communauté. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Inyigisho z’uburongozi, inama z’ikibano, abahanuzi n’ugutanga ivyiyumviro.'
                        : 'Académie du leadership, réunions communautaires, mentorat et propositions citoyennes.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A1B9A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.record_voice_over),
                label: Text(
                  rn ? 'INJIRA MURI IJAMBO' : 'ENTRER DANS MON ESPACE',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IjamboMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<IjamboProposal> proposals;
  final ValueChanged<bool> onLanguageChanged;
  final void Function(String problem, String solution) onAddProposal;
  final VoidCallback onBackHome;

  const IjamboMainShell({
    super.key,
    required this.isKirundi,
    required this.proposals,
    required this.onLanguageChanged,
    required this.onAddProposal,
    required this.onBackHome,
  });

  @override
  State<IjamboMainShell> createState() => _IjamboMainShellState();
}

class _IjamboMainShellState extends State<IjamboMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      IjamboAcademyScreen(isKirundi: rn),
      IjamboCommunityScreen(
        isKirundi: rn,
        onAddProposal: widget.onAddProposal,
      ),
      IjamboMentorsScreen(isKirundi: rn),
      IjamboProgressScreen(isKirundi: rn, proposals: widget.proposals),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A1B9A),
        foregroundColor: Colors.white,
        title: const Text("Ijambo Ry'Umugore", style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF6A1B9A), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Inyigisho' : 'Académie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            selectedIcon: const Icon(Icons.groups),
            label: rn ? 'Ikibano' : 'Décisions',
          ),
          NavigationDestination(
            icon: const Icon(Icons.support_agent_outlined),
            selectedIcon: const Icon(Icons.support_agent),
            label: rn ? 'Abahanuzi' : 'Mentors',
          ),
          NavigationDestination(
            icon: const Icon(Icons.trending_up_outlined),
            selectedIcon: const Icon(Icons.trending_up),
            label: rn ? 'Iterambere' : 'Évolution',
          ),
        ],
      ),
    );
  }
}

class IjamboAcademyScreen extends StatelessWidget {
  final bool isKirundi;
  const IjamboAcademyScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'INYIGISHO Z’UBURONGOZI' : 'ACADÉMIE DU LEADERSHIP FÉMININ',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF4A148C)),
        ),
        const SizedBox(height: 10),
        ...List.generate(ijamboLessons.length, (i) {
          final l = ijamboLessons[i];
          final pts = rn ? l.pointsRn : l.pointsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ExpansionTile(
              initiallyExpanded: i == 0,
              leading: Text(l.icon, style: const TextStyle(fontSize: 26)),
              title: Text(rn ? l.titleRn : l.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              subtitle: Text(l.duration, style: const TextStyle(fontSize: 12)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: pts
                        .map((p) => Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 8),
        Text(
          rn ? 'GUHINDUKA KU BITEKEREZO' : 'DÉCONSTRUIRE LES STÉRÉOTYPES',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF00695C)),
        ),
        const SizedBox(height: 8),
        ...ijamboMyths.map((m) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              color: const Color(0xFFE0F2F1),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(rn ? m.mythRn : m.mythFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5, color: Color(0xFF004D40))),
                    const SizedBox(height: 6),
                    Text(rn ? m.realityRn : m.realityFr, style: const TextStyle(fontSize: 13, height: 1.35)),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

class IjamboCommunityScreen extends StatefulWidget {
  final bool isKirundi;
  final void Function(String problem, String solution) onAddProposal;

  const IjamboCommunityScreen({
    super.key,
    required this.isKirundi,
    required this.onAddProposal,
  });

  @override
  State<IjamboCommunityScreen> createState() => _IjamboCommunityScreenState();
}

class _IjamboCommunityScreenState extends State<IjamboCommunityScreen> {
  final _probCtrl = TextEditingController();
  final _solCtrl = TextEditingController();

  @override
  void dispose() {
    _probCtrl.dispose();
    _solCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'INAMA Z’IKIBANO (DEMO)' : 'RÉUNIONS COMMUNAUTAIRES (DÉMO)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF4A148C)),
        ),
        const SizedBox(height: 8),
        ...ijamboMeetings.map((m) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFF3E5F5),
                  child: Icon(Icons.event, color: Color(0xFF6A1B9A)),
                ),
                title: Text(rn ? m.titleRn : m.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
                subtitle: Text('${m.date} · ${m.location}\n${m.organizer}'),
                isThreeLine: true,
              ),
            )),
        const SizedBox(height: 16),
        Text(
          rn ? 'TANGA ICIYUMVIRO C’ITERAMBERE' : 'PROPOSER UNE INITIATIVE',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF00695C)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _probCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Ingorane wabonye' : 'Problème identifié',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _solCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: rn ? 'Umuti utanga' : 'Solution proposée',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6A1B9A),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.lightbulb_outline),
          label: Text(rn ? 'BIKA ICIYUMVIRO' : 'ENREGISTRER LA PROPOSITION'),
          onPressed: () {
            final p = _probCtrl.text.trim();
            final s = _solCtrl.text.trim();
            if (p.isEmpty || s.isEmpty) return;
            widget.onAddProposal(p, s);
            _probCtrl.clear();
            _solCtrl.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  rn ? 'Iciyumviro cabitswe (hors-ligne).' : 'Proposition enregistrée localement.',
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class IjamboMentorsScreen extends StatelessWidget {
  final bool isKirundi;
  const IjamboMentorsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'ABAHANUZI BIZEWE (DEMO)' : 'MENTORS VÉRIFIÉS (DÉMO)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF4A148C)),
        ),
        const SizedBox(height: 10),
        ...ijamboMentors.map((m) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFF3E5F5),
                  child: Icon(Icons.person, color: Color(0xFF6A1B9A)),
                ),
                title: Text(m.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${rn ? m.domainRn : m.domainFr}\n📍 ${m.location} · ${m.languages}'),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}

class IjamboProgressScreen extends StatelessWidget {
  final bool isKirundi;
  final List<IjamboProposal> proposals;

  const IjamboProgressScreen({
    super.key,
    required this.isKirundi,
    required this.proposals,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFF3E5F5),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'ITERAMBERE RYANJE (DEMO)' : 'MON ÉVOLUTION (DÉMO)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A148C))),
                const SizedBox(height: 6),
                Text('${proposals.length} ${rn ? 'ivyiyumviro wabikije' : 'proposition(s) enregistrée(s)'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (proposals.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                rn ? 'Nta ciyumviro kirabikwa.' : 'Aucune proposition enregistrée pour le moment.',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          )
        else
          ...proposals.map((p) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.lightbulb, color: Color(0xFF6A1B9A)),
                  title: Text(p.problem, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text(p.solution),
                ),
              )),
      ],
    );
  }
}
