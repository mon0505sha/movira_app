import 'package:flutter/material.dart';
import '../theme/movira_theme.dart';

class MoviraNotificationItem {
  MoviraNotificationItem({
    required this.id,
    required this.category,
    required this.title,
    required this.message,
    required this.timeLabel,
    this.isRead = false,
  });

  final String id;
  /// 'Daily' | 'Tutorial' | 'Discovery' | 'Quiz' | 'Event'
  final String category;
  final String title;
  final String message;
  final String timeLabel;
  bool isRead;
}

/// Notification Center for MOVIRA:
/// - Displays reminders for Daily Learning, Unfinished Tutorials,
///   New Folk Dance Discoveries, Quiz Challenges & Cultural Events
/// - Allows enabling/disabling master reminders and customizing per-category preferences
class MoviraNotificationCenterScreen extends StatefulWidget {
  const MoviraNotificationCenterScreen({
    super.key,
    required this.notifications,
    required this.preferences,
    required this.masterEnabled,
    required this.onMasterChanged,
    required this.onPreferenceChanged,
    required this.onMarkAllRead,
    required this.onNotificationTap,
  });

  final List<MoviraNotificationItem> notifications;
  final Map<String, bool> preferences;
  final bool masterEnabled;
  final ValueChanged<bool> onMasterChanged;
  final void Function(String category, bool enabled) onPreferenceChanged;
  final VoidCallback onMarkAllRead;
  final ValueChanged<MoviraNotificationItem> onNotificationTap;

  @override
  State<MoviraNotificationCenterScreen> createState() =>
      _MoviraNotificationCenterScreenState();
}

class _MoviraNotificationCenterScreenState
    extends State<MoviraNotificationCenterScreen> {
  String _filter = 'All';

  static const Map<String, String> _categoryLabels = {
    'Daily': 'Daily Learning Reminders',
    'Tutorial': 'Unfinished Tutorials',
    'Discovery': 'New Folk Dance Discoveries',
    'Quiz': 'Quiz Challenges',
    'Event': 'Cultural Events',
  };

  static const Map<String, IconData> _categoryIcons = {
    'Daily': Icons.alarm_rounded,
    'Tutorial': Icons.school_rounded,
    'Discovery': Icons.explore_rounded,
    'Quiz': Icons.emoji_events_rounded,
    'Event': Icons.festival_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final visible = widget.notifications.where((n) {
      final enabled = widget.preferences[n.category] ?? true;
      final matchFilter = _filter == 'All' || n.category == _filter;
      return enabled && matchFilter;
    }).toList();

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Notification Center',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              widget.onMarkAllRead();
              setState(() {});
            },
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: Color(0xFFFDE68A),
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
        children: [
          // Master Reminder Toggle Card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: MoviraColors.heroGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: widget.masterEnabled,
              activeThumbColor: const Color(0xFFFDE68A),
              onChanged: (v) {
                widget.onMasterChanged(v);
                setState(() {});
              },
              title: const Text(
                'Enable MOVIRA Reminders',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 14.5,
                ),
              ),
              subtitle: Text(
                widget.masterEnabled
                    ? 'Receiving personalized learning & cultural updates'
                    : 'All reminders paused — turn on anytime',
                style: const TextStyle(color: Colors.white70, fontSize: 11.5),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Category Filter Chips
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: ['All', 'Daily', 'Tutorial', 'Discovery', 'Quiz', 'Event']
                  .map((c) {
                final active = _filter == c;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: active,
                    onSelected: (_) => setState(() => _filter = c),
                    selectedColor: MoviraColors.royalViolet,
                    backgroundColor: MoviraColors.lavenderSoft,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : MoviraColors.deepPurple,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),

          if (!widget.masterEnabled)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: MoviraColors.lavenderSoft,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                'Reminders are currently disabled. Enable reminders above to view your active alerts.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MoviraColors.deepPurple,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'No notifications in this category.',
                textAlign: TextAlign.center,
                style: TextStyle(color: MoviraColors.slateMuted),
              ),
            )
          else
            ...visible.map(
              (n) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: n.isRead ? Colors.white : MoviraColors.lavenderSoft,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: n.isRead
                        ? MoviraColors.borderTint
                        : MoviraColors.royalViolet,
                  ),
                ),
                child: ListTile(
                  onTap: () {
                    setState(() => n.isRead = true);
                    widget.onNotificationTap(n);
                  },
                  leading: CircleAvatar(
                    backgroundColor: MoviraColors.deepPurple,
                    child: Icon(
                      _categoryIcons[n.category] ?? Icons.notifications_rounded,
                      color: const Color(0xFFFDE68A),
                      size: 20,
                    ),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13.5,
                            color: MoviraColors.deepPurple,
                          ),
                        ),
                      ),
                      Text(
                        n.timeLabel,
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: MoviraColors.slateMuted,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    n.message,
                    style: const TextStyle(
                      fontSize: 12,
                      color: MoviraColors.slateMuted,
                    ),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 16),
          const Text(
            'Customize Notification Preferences',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: _categoryLabels.entries.map((e) {
                final on = widget.preferences[e.key] ?? true;
                return SwitchListTile(
                  value: widget.masterEnabled && on,
                  onChanged: widget.masterEnabled
                      ? (v) {
                          widget.onPreferenceChanged(e.key, v);
                          setState(() {});
                        }
                      : null,
                  title: Text(
                    e.value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
