import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

class OfflinePackItem {
  const OfflinePackItem({
    required this.id,
    required this.dance,
    required this.sizeMb,
    required this.materialsSummary,
  });

  final String id;
  final FolkDance dance;
  final double sizeMb;
  final String materialsSummary;
}

/// Offline Learning Center for MOVIRA:
/// - Download supported dance articles, visual artwork images & learning materials
/// - Dedicated "Downloaded Content" section for offline reading & step practice
/// - Includes Community Guidelines, Moderation & Privacy Controls
class MoviraOfflineLearningScreen extends StatefulWidget {
  const MoviraOfflineLearningScreen({
    super.key,
    required this.downloadedIds,
    required this.onToggleDownload,
    required this.onOpenDance,
  });

  final Set<String> downloadedIds;
  final ValueChanged<String> onToggleDownload;
  final ValueChanged<FolkDance> onOpenDance;

  @override
  State<MoviraOfflineLearningScreen> createState() =>
      _MoviraOfflineLearningScreenState();
}

class _MoviraOfflineLearningScreenState
    extends State<MoviraOfflineLearningScreen> {
  String _tab = 'available'; // 'available' | 'downloaded'
  bool _wifiOnly = true;
  bool _deviceOnlyPrivacy = true;
  bool _showSafetyControls = false;

  late final List<OfflinePackItem> _catalog = kMoviraDances
      .take(12)
      .map(
        (d) => OfflinePackItem(
          id: 'off_${d.id}',
          dance: d,
          sizeMb: 4.2 + (d.steps.length * 1.4),
          materialsSummary:
              'Cultural Article · High-Res Artwork · ${d.steps.length} Step Guides',
        ),
      )
      .toList();

  void _openOfflineReader(OfflinePackItem item) {
    final d = item.dance;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.72,
        maxChildSize: 0.92,
        builder: (_, ctrl) => ListView(
          controller: ctrl,
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: const Text(
                    'AVAILABLE OFFLINE ✓',
                    style: TextStyle(
                      color: Color(0xFF059669),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              height: 150,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: d.gradientColors),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: MoviraDanceArtwork(
                  artworkKey: d.artworkKey,
                  size: 96,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '${d.countryFlag} ${d.name} · Offline Pack',
              style: const TextStyle(
                fontFamily: 'Cinzel',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: MoviraColors.deepPurple,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              d.history,
              style: const TextStyle(
                fontSize: 13,
                height: 1.45,
                color: MoviraColors.deepPurple,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Costume: ${d.costumeDetails}',
              style: const TextStyle(
                fontSize: 12,
                color: MoviraColors.slateMuted,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Offline Learning Steps',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: MoviraColors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            ...List.generate(d.steps.length, (i) {
              final st = d.steps[i];
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: MoviraColors.lavenderSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '${i + 1}. ${st.title} — ${st.description}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: MoviraColors.deepPurple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showGuidelinesDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'Offline Learning & Community Guidelines',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontWeight: FontWeight.w700,
            color: MoviraColors.deepPurple,
          ),
        ),
        content: const Text(
          '• Offline articles, artwork, and step guides are licensed strictly for personal cultural study.\n\n'
          '• Always preserve cultural attribution to regional artists and communities.\n\n'
          '• Report any cultural inaccuracy or moderation concern anytime.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(backgroundColor: MoviraColors.deepPurple),
            child: const Text('Got It'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final downloaded = _catalog
        .where((item) => widget.downloadedIds.contains(item.id))
        .toList();
    final totalMb = downloaded.fold<double>(0, (s, x) => s + x.sizeMb);

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Offline Learning',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Guidelines',
            onPressed: _showGuidelinesDialog,
            icon: const Icon(Icons.gavel_rounded, color: Color(0xFFFDE68A)),
          ),
          IconButton(
            tooltip: 'Privacy & Moderation',
            onPressed: () =>
                setState(() => _showSafetyControls = !_showSafetyControls),
            icon: const Icon(Icons.shield_rounded, color: Colors.white),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
        children: [
          // Storage Summary Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: MoviraColors.heroGradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.offline_pin_rounded,
                    color: Color(0xFFFDE68A),
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${downloaded.length} Packs Downloaded (${totalMb.toStringAsFixed(1)} MB)',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'Articles, images & step guides saved for offline study',
                        style: TextStyle(color: Colors.white70, fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          if (_showSafetyControls)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: MoviraColors.lavenderSoft,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: MoviraColors.borderTint),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Moderation & Privacy Controls',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _wifiOnly,
                    onChanged: (v) => setState(() => _wifiOnly = v),
                    title: const Text('Download on Wi-Fi Only',
                        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _deviceOnlyPrivacy,
                    onChanged: (v) => setState(() => _deviceOnlyPrivacy = v),
                    title: const Text('Keep Downloads Private to This Device',
                        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),

          // Two-Tab Switcher: Available Packs | Downloaded Content
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Available (${_catalog.length})',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  selected: _tab == 'available',
                  onSelected: (_) => setState(() => _tab = 'available'),
                  selectedColor: MoviraColors.deepPurple,
                  labelStyle: TextStyle(
                    color: _tab == 'available'
                        ? Colors.white
                        : MoviraColors.deepPurple,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ChoiceChip(
                  label: SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Downloaded (${downloaded.length})',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  selected: _tab == 'downloaded',
                  onSelected: (_) => setState(() => _tab = 'downloaded'),
                  selectedColor: MoviraColors.deepPurple,
                  labelStyle: TextStyle(
                    color: _tab == 'downloaded'
                        ? Colors.white
                        : MoviraColors.deepPurple,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (_tab == 'downloaded' && downloaded.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: MoviraColors.lavenderSoft,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                'No offline packs downloaded yet. Tap Download on any dance pack in Available.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MoviraColors.deepPurple,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else
            ...(_tab == 'downloaded' ? downloaded : _catalog).map((item) {
              final isDl = widget.downloadedIds.contains(item.id);
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isDl
                        ? const Color(0xFF059669)
                        : MoviraColors.borderTint,
                  ),
                ),
                child: ListTile(
                  onTap: isDl
                      ? () => _openOfflineReader(item)
                      : () => widget.onOpenDance(item.dance),
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient:
                          LinearGradient(colors: item.dance.gradientColors),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Center(
                      child: MoviraDanceArtwork(
                        artworkKey: item.dance.artworkKey,
                        size: 32,
                      ),
                    ),
                  ),
                  title: Text(
                    '${item.dance.countryFlag} ${item.dance.name}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  subtitle: Text(
                    '${item.materialsSummary} · ${item.sizeMb.toStringAsFixed(1)} MB',
                    style: const TextStyle(fontSize: 11),
                  ),
                  trailing: IconButton(
                    tooltip: isDl ? 'Remove Download' : 'Download Offline',
                    onPressed: () => widget.onToggleDownload(item.id),
                    icon: Icon(
                      isDl
                          ? Icons.download_done_rounded
                          : Icons.download_for_offline_rounded,
                      color: isDl
                          ? const Color(0xFF059669)
                          : MoviraColors.royalViolet,
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
