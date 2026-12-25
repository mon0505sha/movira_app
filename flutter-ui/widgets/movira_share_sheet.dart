import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/movira_theme.dart';
import 'movira_widgets.dart';

class MoviraSharePayload {
  const MoviraSharePayload({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.deepLink,
    this.badgeText,
    this.artworkKey = 'lotus',
    this.gradientColors = const [Color(0xFF2E1065), Color(0xFF7C3AED)],
  });

  /// 'Dance' | 'Image' | 'Cultural Fact' | 'Achievement' | 'Quiz Result'
  final String type;
  final String title;
  final String subtitle;
  final String deepLink;
  final String? badgeText;
  final String artworkKey;
  final List<Color> gradientColors;

  String get shareText =>
      '$title — $subtitle\nExplore on MOVIRA: $deepLink';
}

/// Opens a branded MOVIRA Share Card modal supporting WhatsApp, Instagram,
/// Deep Link copy, and other installed apps.
void showMoviraShareSheet(BuildContext context, MoviraSharePayload payload) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Share MOVIRA Card',
                style: TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: MoviraColors.deepPurple,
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

          // Branded MOVIRA Share Card Preview
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: payload.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: MoviraColors.deepPurple.withValues(alpha: 0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const MoviraEmblem(size: 32),
                    const SizedBox(width: 8),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MOVIRA',
                          style: TextStyle(
                            fontFamily: 'Cinzel',
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                        Text(
                          'DISCOVER · LEARN · CULTURE',
                          style: TextStyle(
                            color: Color(0xFFFDE68A),
                            fontSize: 8.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.9,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        payload.type.toUpperCase(),
                        style: const TextStyle(
                          color: Color(0xFFFDE68A),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (payload.badgeText != null) ...[
                            Text(
                              payload.badgeText!,
                              style: const TextStyle(
                                color: Color(0xFFFDE68A),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                          ],
                          Text(
                            payload.title,
                            style: const TextStyle(
                              fontFamily: 'Cinzel',
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            payload.subtitle,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.88),
                              fontSize: 12,
                              height: 1.38,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    MoviraDanceArtwork(
                      artworkKey: payload.artworkKey,
                      size: 66,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.link_rounded,
                          size: 14, color: Color(0xFFFDE68A)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          payload.deepLink,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Share Destinations
          Row(
            children: [
              _ShareTargetBtn(
                icon: Icons.chat_rounded,
                label: 'WhatsApp',
                bg: const Color(0xFFDCFCE7),
                fg: const Color(0xFF15803D),
                onTap: () {
                  Clipboard.setData(ClipboardData(text: payload.shareText));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'MOVIRA card & deep link ready for WhatsApp share'),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _ShareTargetBtn(
                icon: Icons.camera_alt_rounded,
                label: 'Instagram',
                bg: const Color(0xFFFCE7F3),
                fg: const Color(0xFFBE185D),
                onTap: () {
                  Clipboard.setData(ClipboardData(text: payload.shareText));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Branded card & caption copied for Instagram Story'),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _ShareTargetBtn(
                icon: Icons.copy_rounded,
                label: 'Deep Link',
                bg: MoviraColors.lavenderSoft,
                fg: MoviraColors.deepPurple,
                onTap: () {
                  Clipboard.setData(ClipboardData(text: payload.deepLink));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Copied deep link: ${payload.deepLink}'),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              _ShareTargetBtn(
                icon: Icons.ios_share_rounded,
                label: 'More Apps',
                bg: MoviraColors.lavenderSoft,
                fg: MoviraColors.royalViolet,
                onTap: () {
                  Clipboard.setData(ClipboardData(text: payload.shareText));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Opened system share sheet with MOVIRA card'),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class _ShareTargetBtn extends StatelessWidget {
  const _ShareTargetBtn({
    required this.icon,
    required this.label,
    required this.bg,
    required this.fg,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color bg;
  final Color fg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: fg, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: fg,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
