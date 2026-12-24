import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

class MoviraDiscoverScreen extends StatefulWidget {
  const MoviraDiscoverScreen({super.key, required this.onOpenDance});
  final ValueChanged<FolkDance> onOpenDance;

  @override
  State<MoviraDiscoverScreen> createState() => _MoviraDiscoverScreenState();
}

class _MoviraDiscoverScreenState extends State<MoviraDiscoverScreen> {
  String _query = '';
  String _level = 'All';

  @override
  Widget build(BuildContext context) {
    final list = kMoviraDances.where((d) {
      final q = _query.trim().toLowerCase();
      final matchQ = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.origin.toLowerCase().contains(q);
      final matchL = _level == 'All' || d.level == _level;
      return matchQ && matchL;
    }).toList();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          MoviraSpacing.pagePad,
          14,
          MoviraSpacing.pagePad,
          MoviraSpacing.navBottomPad,
        ),
        children: [
          const Text(
            'Discover',
            style: TextStyle(
              fontFamily: 'Cinzel',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Explore authentic folk dances across cultures',
            style: TextStyle(fontSize: 13, color: MoviraColors.muted),
          ),
          const SizedBox(height: 14),
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search Garba, Flamenco, Japan…',
              prefixIcon: const Icon(Icons.search_rounded, color: MoviraColors.imperialViolet),
              filled: true,
              fillColor: MoviraColors.surfaceTint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: ['All', 'Beginner', 'Intermediate'].map((l) {
              final active = l == _level;
              return ChoiceChip(
                label: Text(l),
                selected: active,
                onSelected: (_) => setState(() => _level = l),
                selectedColor: MoviraColors.deepPurple,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: active ? Colors.white : MoviraColors.muted,
                ),
                shape: const StadiumBorder(),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          ...list.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                onTap: () => widget.onOpenDance(d),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: MoviraColors.lavenderBorder),
                ),
                tileColor: Colors.white,
                leading: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: d.gradientColors),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(child: MoviraEmblem(size: 38)),
                ),
                title: Text(
                  d.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: MoviraColors.deepPurple,
                  ),
                ),
                subtitle: Text('${d.origin} · ${d.bpm} BPM · ${d.duration}'),
                trailing: const Icon(Icons.chevron_right_rounded, color: MoviraColors.imperialViolet),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
