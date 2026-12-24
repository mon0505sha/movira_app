import 'package:flutter/material.dart';

class DanceStep {
  const DanceStep({required this.title, required this.description});
  final String title;
  final String description;
}

class FolkDance {
  const FolkDance({
    required this.id,
    required this.name,
    required this.region,
    required this.origin,
    required this.level,
    required this.duration,
    required this.bpm,
    required this.rating,
    required this.story,
    required this.musicNote,
    required this.gradientColors,
    required this.steps,
  });

  final String id;
  final String name;
  final String region;
  final String origin;
  final String level;
  final String duration;
  final int bpm;
  final String rating;
  final String story;
  final String musicNote;
  final List<Color> gradientColors;
  final List<DanceStep> steps;
}

const List<FolkDance> kMoviraDances = [
  FolkDance(
    id: 'garba',
    name: 'Garba',
    region: 'India',
    origin: 'Gujarat, India',
    level: 'Beginner',
    duration: '18 min',
    bpm: 128,
    rating: '4.9',
    story:
        'A radiant circle dance performed around a sacred lamp during Navratri, symbolizing cosmic rhythm and joyful unity.',
    musicNote:
        'Driven by the resonant dhol and crisp hand claps in an infectious 6-beat cycle.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF6D28D9), Color(0xFF8B5CF6)],
    steps: [
      DanceStep(title: 'Soft Grounded Sway', description: 'Step right-to-left with relaxed knees along the circle.'),
      DanceStep(title: 'Double Clap Arc', description: 'Sweep palms upward clapping twice on beats 2 and 3.'),
      DanceStep(title: 'Three-Clap Turn', description: 'Pivot gracefully over your left shoulder on beat 4.'),
      DanceStep(title: 'Lotus Wrist Flourish', description: 'Circle wrists softly as arms open outward.'),
      DanceStep(title: 'Circle Sync Finale', description: 'Close the 8-beat phrase with energized travel steps.'),
    ],
  ),
  FolkDance(
    id: 'flamenco',
    name: 'Flamenco',
    region: 'Spain',
    origin: 'Andalusia, Spain',
    level: 'Intermediate',
    duration: '24 min',
    bpm: 112,
    rating: '4.8',
    story:
        'Born at Andalusian cultural crossroads, Flamenco fuses noble posture, expressive wrist spirals, and percussive footwork.',
    musicNote:
        'Anchored by the 12-beat compás, acoustic guitar rasgueado, and crisp palmas.',
    gradientColors: [Color(0xFF4C1D95), Color(0xFF7C3AED), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Noble Posture', description: 'Lift sternum tall and frame elbows cleanly.'),
      DanceStep(title: 'Floreo Wrist Spiral', description: 'Rotate wrists like unfolding petals.'),
      DanceStep(title: 'Golpe Accent Step', description: 'Strike flat foot gently on beats 1 and 4.'),
      DanceStep(title: 'Shoulder Frame Turn', description: 'Pivot cleanly with focused head spotting.'),
    ],
  ),
  FolkDance(
    id: 'bhangra',
    name: 'Bhangra',
    region: 'India',
    origin: 'Punjab, India',
    level: 'Beginner',
    duration: '15 min',
    bpm: 142,
    rating: '4.9',
    story:
        'Celebratory Punjabi harvest folk dance radiating vibrant joy through bouncing shoulders and soaring arms.',
    musicNote: 'Powered by the unmistakable dhol heartbeat and high-spirited folk melodies.',
    gradientColors: [Color(0xFF2E1065), Color(0xFF5B21B6), Color(0xFF9333EA)],
    steps: [
      DanceStep(title: 'Shoulder Bounce', description: 'Pulse both shoulders lightly on every beat.'),
      DanceStep(title: 'Harvest Reach', description: 'Extend arms skyward diagonally with open palms.'),
      DanceStep(title: 'Punjab Side Kick', description: 'Alternate heel taps synced to the bass.'),
      DanceStep(title: 'Spin & Celebrate', description: 'Finish each phrase with a buoyant clap turn.'),
    ],
  ),
  FolkDance(
    id: 'bonodori',
    name: 'Bon Odori',
    region: 'Japan',
    origin: 'Kyoto, Japan',
    level: 'Beginner',
    duration: '14 min',
    bpm: 96,
    rating: '4.9',
    story:
        'Danced beneath glowing lanterns during summer Obon festivals, inspired by waves, moon, and breeze.',
    musicNote: 'Steady taiko drum heartbeat woven with nostalgic bamboo flute melodies.',
    gradientColors: [Color(0xFF312E81), Color(0xFF6D28D9), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Lantern Push', description: 'Slide forward tracing a soft crescent arc.'),
      DanceStep(title: 'Harvest Wave', description: 'Sweep wrists gently downward like brushing stalks.'),
      DanceStep(title: 'Moonlight Clap', description: 'Draw hands together before gazing upward.'),
      DanceStep(title: 'Circle Glide', description: 'Keep transitions fluid around the lantern ring.'),
    ],
  ),
];
