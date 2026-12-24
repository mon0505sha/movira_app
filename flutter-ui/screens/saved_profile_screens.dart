import 'package:flutter/material.dart';
import '../models/auth_state.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

class MoviraSavedScreen extends StatelessWidget {
  const MoviraSavedScreen({
    super.key,
    required this.savedIds,
    required this.onOpenDance,
    this.isGuest = false,
    this.onRequestAuth,
  });

  final Set<String> savedIds;
  final ValueChanged<FolkDance> onOpenDance;
  final bool isGuest;
  final VoidCallback? onRequestAuth;

  @override
  Widget build(BuildContext context) {
    final saved = kMoviraDances.where((d) => savedIds.contains(d.id)).toList();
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
            'Collection',
            style: TextStyle(
              fontFamily: 'Cinzel',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 14),
          if (isGuest)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: MoviraColors.softLavender,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: MoviraColors.lavenderBorder),
              ),
              child: Column(
                children: [
                  const MoviraEmblem(size: 56),
                  const SizedBox(height: 12),
                  const Text(
                    'Sign in to save your dances',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'You can still discover folk dances and read cultural stories in Guest Mode.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5, color: MoviraColors.muted),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: onRequestAuth,
                    style: FilledButton.styleFrom(
                      backgroundColor: MoviraColors.imperialViolet,
                    ),
                    child: const Text('Sign In / Create Account'),
                  ),
                ],
              ),
            )
          else
            ...saved.map(
              (d) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  onTap: () => onOpenDance(d),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: MoviraColors.lavenderBorder),
                  ),
                  leading: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: d.gradientColors),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(child: MoviraEmblem(size: 32)),
                  ),
                  title: Text(d.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(d.origin),
                  trailing: const Icon(Icons.bookmark_rounded, color: MoviraColors.heritageGold),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class MoviraProfileScreen extends StatelessWidget {
  const MoviraProfileScreen({
    super.key,
    required this.authController,
    required this.onRequestAuth,
  });

  final MoviraAuthController authController;
  final VoidCallback onRequestAuth;

  @override
  Widget build(BuildContext context) {
    final user = authController.user;
    final isGuest = !authController.isAuthenticated;

    return ListView(
      padding: const EdgeInsets.only(bottom: MoviraSpacing.navBottomPad),
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(
            20,
            MediaQuery.of(context).padding.top + 24,
            20,
            34,
          ),
          decoration: const BoxDecoration(
            gradient: MoviraColors.heroGradient,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 38,
                backgroundColor: MoviraColors.heritageGold,
                child: CircleAvatar(
                  radius: 35,
                  backgroundColor: MoviraColors.midPurple,
                  child: Text(
                    user.initials,
                    style: const TextStyle(
                      fontFamily: 'Cinzel',
                      fontSize: 26,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                user.name,
                style: const TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isGuest
                    ? 'Guest Mode · Basic Access'
                    : '${user.email} · ${user.provider == AuthProviderType.google ? "Google" : "Email"}',
                style: const TextStyle(
                  color: Color(0xFFFDE68A),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              if (isGuest)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: MoviraColors.softLavender,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: MoviraColors.lavenderBorder),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Unlock Full Experience',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: MoviraColors.deepPurple,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Save dances, earn streaks & sync across devices.',
                              style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: onRequestAuth,
                        style: FilledButton.styleFrom(
                          backgroundColor: MoviraColors.imperialViolet,
                        ),
                        child: const Text('Sign In'),
                      ),
                    ],
                  ),
                ),
              Card(
                child: SwitchListTile(
                  value: true,
                  onChanged: (_) {},
                  title: const Text('Daily Practice Reminder',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: const Text('6:30 PM gentle chime'),
                ),
              ),
              if (!isGuest) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      authController.signOut();
                      onRequestAuth();
                    },
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text('Sign Out'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
