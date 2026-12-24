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
    required this.country,
    required this.state,
    required this.region,
    required this.category,
    required this.origin,
    required this.shortDescription,
    required this.level,
    required this.duration,
    required this.bpm,
    required this.rating,
    required this.story,
    required this.musicNote,
    required this.gradientColors,
    required this.steps,
    this.isFeatured = false,
    this.artworkKey = 'lotus',
  });

  final String id;
  final String name;
  final String country;
  final String state;
  final String region;
  final String category;
  final String origin;
  final String shortDescription;
  final String level;
  final String duration;
  final int bpm;
  final String rating;
  final String story;
  final String musicNote;
  final List<Color> gradientColors;
  final List<DanceStep> steps;
  final bool isFeatured;
  final String artworkKey;
}

const List<FolkDance> kMoviraDances = [
  FolkDance(
    id: 'garba',
    name: 'Garba',
    country: 'India',
    state: 'Gujarat',
    region: 'South Asia',
    category: 'Devotional',
    origin: 'Gujarat, India',
    shortDescription: 'Joyful Navratri circle dance with rhythmic claps around a glowing lamp.',
    level: 'Beginner',
    duration: '18 min',
    bpm: 128,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'lotus',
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
    id: 'bhangra',
    name: 'Bhangra',
    country: 'India',
    state: 'Punjab',
    region: 'South Asia',
    category: 'Harvest',
    origin: 'Punjab, India',
    shortDescription: 'High-energy harvest celebration powered by booming dhol beats and leaps.',
    level: 'Beginner',
    duration: '15 min',
    bpm: 142,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'drum',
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
    id: 'ghoomar',
    name: 'Ghoomar',
    country: 'India',
    state: 'Rajasthan',
    region: 'South Asia',
    category: 'Festival',
    origin: 'Rajasthan, India',
    shortDescription: 'Graceful royal pirouettes showcasing swirling embroidered ghagra skirts.',
    level: 'Intermediate',
    duration: '20 min',
    bpm: 108,
    rating: '4.8',
    isFeatured: true,
    artworkKey: 'lotus',
    story:
        'Originating in the royal courts of Rajasthan, Ghoomar enchants audiences with hypnotic circular turns and delicate hand poise.',
    musicNote: 'Accompanied by dholak drums, harmonium, and soulful Rajasthani folk ballads.',
    gradientColors: [Color(0xFF4A044E), Color(0xFF7E22CE), Color(0xFFA855F7)],
    steps: [
      DanceStep(title: 'Skirt Hold Poise', description: 'Hold skirt sides delicately keeping elbows softly lifted.'),
      DanceStep(title: 'Quarter Turn Drift', description: 'Rotate smoothly on ball of foot across four gentle beats.'),
      DanceStep(title: 'Veil Wrist Wave', description: 'Trace soft curves near shoulders with relaxed wrists.'),
      DanceStep(title: 'Royal Spin Settle', description: 'Flow into a poised sway facing the center.'),
    ],
  ),
  FolkDance(
    id: 'bihu',
    name: 'Bihu',
    country: 'India',
    state: 'Assam',
    region: 'South Asia',
    category: 'Harvest',
    origin: 'Assam, India',
    shortDescription: 'Springtime festival dance marked by brisk steps and joyful hand flicks.',
    level: 'Beginner',
    duration: '16 min',
    bpm: 134,
    rating: '4.8',
    artworkKey: 'wave',
    story:
        'Performed during Rongali Bihu in Assam, this exuberant dance greets the Assamese New Year with youthful energy and nature songs.',
    musicNote: 'Pepa buffalo-horn pipe, gogona jaw harp, and brisk dhol rhythms.',
    gradientColors: [Color(0xFF1E1B4B), Color(0xFF6D28D9), Color(0xFFC084FC)],
    steps: [
      DanceStep(title: 'Brisk Hip Sway', description: 'Shift weight rhythmically with light bouncy knees.'),
      DanceStep(title: 'Lotus Palm Flick', description: 'Flick fingertips playfully outward at shoulder height.'),
      DanceStep(title: 'Spring Circle Run', description: 'Glide in crisp tiny steps forming a joyful arc.'),
    ],
  ),
  FolkDance(
    id: 'karagattam',
    name: 'Karagattam',
    country: 'India',
    state: 'Tamil Nadu',
    region: 'South Asia',
    category: 'Devotional',
    origin: 'Tamil Nadu, India',
    shortDescription: 'Poised ancient temple dance balancing a floral pot with agile footwork.',
    level: 'Advanced',
    duration: '22 min',
    bpm: 118,
    rating: '4.9',
    artworkKey: 'lotus',
    story:
        'A revered Tamil folk art dedicated to rain goddess Mariamman, blending astonishing balance with expressive rhythm.',
    musicNote: 'Percussive thavil drums and soaring nadaswaram reeds set a festive pulse.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF4C1D95), Color(0xFF7C3AED)],
    steps: [
      DanceStep(title: 'Centered Crown Balance', description: 'Align ears, shoulders, and spine in quiet stillness.'),
      DanceStep(title: 'Grounded Heel Glide', description: 'Travel softly without bobbing the upper torso.'),
      DanceStep(title: 'Circular Shoulder Frame', description: 'Rotate arms gracefully while keeping focus steady.'),
    ],
  ),
  FolkDance(
    id: 'thiruvathira',
    name: 'Thiruvathira',
    country: 'India',
    state: 'Kerala',
    region: 'South Asia',
    category: 'Ceremonial',
    origin: 'Kerala, India',
    shortDescription: 'Serene lamp-lit circle dance of graceful claps and lotus hand gestures.',
    level: 'Beginner',
    duration: '14 min',
    bpm: 92,
    rating: '4.7',
    artworkKey: 'wave',
    story:
        'Danced in pristine ivory-and-gold kasavu sarees around a brass lamp, celebrating harmony and grace in Kerala.',
    musicNote: 'Melodic Malayalam folk verses paced by gentle hand claps and soft cymbals.',
    gradientColors: [Color(0xFF2E1065), Color(0xFF6D28D9), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Lamp Salutation', description: 'Bow palms smoothly toward the central light.'),
      DanceStep(title: 'Flowing Step Clap', description: 'Step softly diagonally clapping at low chest level.'),
      DanceStep(title: 'Gentle Wave Turn', description: 'Revolve smoothly maintaining unified circle spacing.'),
    ],
  ),
  FolkDance(
    id: 'flamenco',
    name: 'Flamenco',
    country: 'Spain',
    state: 'Andalusia',
    region: 'Europe',
    category: 'Festival',
    origin: 'Andalusia, Spain',
    shortDescription: 'Passionate Spanish expression fusing poetic wrists and percussive heels.',
    level: 'Intermediate',
    duration: '24 min',
    bpm: 112,
    rating: '4.8',
    isFeatured: true,
    artworkKey: 'fan',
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
    id: 'kpanlogo',
    name: 'Kpanlogo',
    country: 'Ghana',
    state: 'Greater Accra',
    region: 'West Africa',
    category: 'Social',
    origin: 'Accra, Ghana',
    shortDescription: 'Vibrant West African polyrhythms blending grounded grooves and storytelling.',
    level: 'Intermediate',
    duration: '20 min',
    bpm: 124,
    rating: '4.8',
    isFeatured: true,
    artworkKey: 'drum',
    story:
        'Rooted in Ga heritage in Ghana, Kpanlogo fuses grounded West African hip polyrhythms with expressive community storytelling.',
    musicNote: 'Interlocking bell patterns guide three talking drums in syncopated layers.',
    gradientColors: [Color(0xFF22083D), Color(0xFF6D28D9), Color(0xFFC084FC)],
    steps: [
      DanceStep(title: 'Grounded Stance', description: 'Bend knees low with balanced weight over mid-foot.'),
      DanceStep(title: 'Bell Rhythm Step', description: 'Step side-touch in sync with the metallic bell.'),
      DanceStep(title: 'Ribcage Ripple', description: 'Flow smoothly from hips through mid-back.'),
    ],
  ),
  FolkDance(
    id: 'bonodori',
    name: 'Bon Odori',
    country: 'Japan',
    state: 'Kyoto',
    region: 'East Asia',
    category: 'Ceremonial',
    origin: 'Kyoto, Japan',
    shortDescription: 'Serene lantern-lit summer dance inspired by gentle waves and moonlight.',
    level: 'Beginner',
    duration: '14 min',
    bpm: 96,
    rating: '4.9',
    artworkKey: 'wave',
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
  FolkDance(
    id: 'folklorico',
    name: 'Folklórico',
    country: 'Mexico',
    state: 'Jalisco',
    region: 'Latin America',
    category: 'Festival',
    origin: 'Jalisco, Mexico',
    shortDescription: 'Radiant swirling ribbon skirts paired with crisp mariachi heel stamps.',
    level: 'Advanced',
    duration: '26 min',
    bpm: 132,
    rating: '4.9',
    artworkKey: 'fan',
    story:
        'Ballet Folklórico bursts onto the stage with painted ribbon skirts forming radiant flowers in motion.',
    musicNote: 'Accompanied by spirited mariachi violins, trumpets, and vihuelas.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF86198F), Color(0xFF7C3AED)],
    steps: [
      DanceStep(title: 'Ribbon Skirt Lift', description: 'Hold hem cleanly at shoulder width.'),
      DanceStep(title: 'Zapateado Triad', description: 'Articulate heel, flat, heel cleanly beneath center.'),
      DanceStep(title: 'Figure-Eight Faldeo', description: 'Sweep billowing pleated arcs smoothly.'),
    ],
  ),
  FolkDance(
    id: 'ceilidh',
    name: 'Scottish Ceilidh',
    country: 'Scotland',
    state: 'Highlands',
    region: 'Europe',
    category: 'Social',
    origin: 'Highlands, Scotland',
    shortDescription: 'Lively Highland partner reels with joyful skips and fiddle harmonies.',
    level: 'Beginner',
    duration: '17 min',
    bpm: 122,
    rating: '4.7',
    artworkKey: 'drum',
    story:
        'A heartwarming Highland gathering tradition uniting generations through upbeat group reels and welcoming laughter.',
    musicNote: 'Energetic Scottish fiddles, accordions, and crisp snare pulses.',
    gradientColors: [Color(0xFF1E1B4B), Color(0xFF5B21B6), Color(0xFF8B5CF6)],
    steps: [
      DanceStep(title: 'Skip-Change Step', description: 'Light brisk forward skip leading with arched toe.'),
      DanceStep(title: 'Partner Arm Swing', description: 'Link elbows for a brisk clockwise reel turn.'),
      DanceStep(title: 'Strip the Willow', description: 'Weave smoothly down the facing group lines.'),
    ],
  ),
  FolkDance(
    id: 'samba',
    name: 'Samba de Roda',
    country: 'Brazil',
    state: 'Bahia',
    region: 'Latin America',
    category: 'Social',
    origin: 'Bahia, Brazil',
    shortDescription: 'Sunlit Afro-Brazilian circle groove driven by shimmering percussion.',
    level: 'Intermediate',
    duration: '19 min',
    bpm: 106,
    rating: '4.8',
    artworkKey: 'wave',
    story:
        'The soulful ancestor of modern Samba, celebrating community joy, rhythmic hand claps, and fluid footwork in Bahia.',
    musicNote: 'Warm pandeiro tambourines, berimbau rhythms, and call-and-response vocals.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF6D28D9), Color(0xFFD946EF)],
    steps: [
      DanceStep(title: 'Miudinho Footwork', description: 'Shuffle light quick steps close to the ground.'),
      DanceStep(title: 'Hip Pulse Sync', description: 'Isolate hips gently with relaxed upper shoulders.'),
      DanceStep(title: 'Umbigada Greeting', description: 'Invite the next dancer into the joyful circle.'),
    ],
  ),
];
