import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

class MoviraPracticeScreen extends StatefulWidget {
  const MoviraPracticeScreen({super.key, required this.dance});
  final FolkDance dance;

  @override
  State<MoviraPracticeScreen> createState() => _MoviraPracticeScreenState();
}

class _MoviraPracticeScreenState extends State<MoviraPracticeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  int _step = 0;
  double _speed = 1.0;
  double _volume = 0.85;
  bool _muted = false;
  bool _playing = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (60000 / widget.dance.bpm).round()),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _playing = !_playing;
      if (_playing) {
        _pulse.duration = Duration(
          milliseconds: (60000 / (widget.dance.bpm * _speed)).round(),
        );
        _pulse.repeat();
      } else {
        _pulse.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final step = widget.dance.steps[_step];
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: MoviraColors.heroGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                    ),
                    Text(
                      widget.dance.name,
                      style: const TextStyle(
                        fontFamily: 'Cinzel',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '${(widget.dance.bpm * _speed).round()} BPM',
                      style: const TextStyle(
                        color: Color(0xFFFDE68A),
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Center(
                    child: AnimatedBuilder(
                      animation: _pulse,
                      builder: (_, child) {
                        final scale = 1.0 + (_playing ? _pulse.value * 0.25 : 0);
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            Transform.scale(
                              scale: scale,
                              child: Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: MoviraColors.heritageGold.withValues(
                                      alpha: _playing ? (1 - _pulse.value) : 0.35,
                                    ),
                                    width: 2.5,
                                  ),
                                ),
                              ),
                            ),
                            child!,
                          ],
                        );
                      },
                      child: ClipOval(
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.1),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: Image.network(
                            widget.dance.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Center(child: MoviraEmblem(size: 86)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Step ${_step + 1} of ${widget.dance.steps.length}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.imperialViolet,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step.description,
                        style: const TextStyle(fontSize: 13, color: MoviraColors.muted),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [0.5, 0.75, 1.0].map((s) {
                          final active = s == _speed;
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 3),
                              child: OutlinedButton(
                                onPressed: () => setState(() {
                                  _speed = s;
                                  if (_playing) {
                                    _pulse.duration = Duration(
                                      milliseconds:
                                          (60000 / (widget.dance.bpm * _speed)).round(),
                                    );
                                    _pulse.repeat();
                                  }
                                }),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor:
                                      active ? MoviraColors.deepPurple : MoviraColors.surfaceTint,
                                  foregroundColor:
                                      active ? MoviraColors.heritageGold : MoviraColors.muted,
                                ),
                                child: Text('${s}x'),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => setState(() => _muted = !_muted),
                            icon: Icon(
                              (_muted || _volume == 0)
                                  ? Icons.volume_off_rounded
                                  : Icons.volume_up_rounded,
                              color: MoviraColors.imperialViolet,
                            ),
                          ),
                          Expanded(
                            child: Slider(
                              value: _muted ? 0.0 : _volume,
                              min: 0.0,
                              max: 1.0,
                              activeColor: MoviraColors.imperialViolet,
                              onChanged: (v) => setState(() {
                                _volume = v;
                                _muted = v == 0;
                              }),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Play Topic Music',
                            onPressed: () async {
                              final q = Uri.encodeComponent(
                                  '${widget.dance.name} ${widget.dance.music} folk music');
                              await launchUrl(
                                Uri.parse(
                                    'https://www.youtube.com/results?search_query=$q'),
                                mode: LaunchMode.externalApplication,
                              );
                            },
                            icon: const Icon(Icons.music_note_rounded,
                                color: MoviraColors.deepPurple),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => setState(() {
                              _step = (_step - 1 + widget.dance.steps.length) %
                                  widget.dance.steps.length;
                            }),
                            icon: const Icon(Icons.skip_previous_rounded),
                          ),
                          FloatingActionButton(
                            onPressed: _togglePlay,
                            backgroundColor: MoviraColors.imperialViolet,
                            foregroundColor: Colors.white,
                            child: Icon(_playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
                          ),
                          IconButton(
                            onPressed: () => setState(() {
                              _step = (_step + 1) % widget.dance.steps.length;
                            }),
                            icon: const Icon(Icons.skip_next_rounded),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
