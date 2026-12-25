import 'package:flutter/material.dart';

class DanceStep {
  const DanceStep({required this.title, required this.description});
  final String title;
  final String description;
}

class DanceVideo {
  const DanceVideo({
    required this.title,
    required this.channel,
    required this.duration,
    required this.durationSeconds,
    required this.type,
    required this.youtubeSearchUrl,
    this.youtubeVideoId,
  });

  final String title;
  final String channel;
  final String duration;
  final int durationSeconds;
  /// 'Performance' | 'Tutorial' | 'Practice'
  final String type;
  final String youtubeSearchUrl;
  /// Optional licensed YouTube ID for native WebView/iframe embed when online.
  final String? youtubeVideoId;
}

class FolkDance {
  const FolkDance({
    required this.id,
    required this.name,
    required this.country,
    required this.state,
    required this.region,
    required this.category,
    required this.culture,
    required this.costume,
    required this.costumeDetails,
    required this.music,
    required this.instruments,
    required this.origin,
    required this.geoLocation,
    required this.shortDescription,
    required this.level,
    required this.duration,
    required this.bpm,
    required this.rating,
    required this.story,
    required this.history,
    required this.culturalSignificance,
    required this.performanceStyle,
    required this.interestingFacts,
    required this.musicNote,
    required this.gradientColors,
    required this.steps,
    required this.videos,
    required this.relatedDanceIds,
    this.isFeatured = false,
    this.artworkKey = 'lotus',
    this.kathakComparison,
    this.photoUrl,
  });

  final String id;
  final String name;
  final String country;
  final String state;
  final String region;
  final String category;
  final String culture;
  final String costume;
  final String costumeDetails;
  final String music;
  final List<String> instruments;
  final String origin;
  final String geoLocation;
  final String shortDescription;
  final String level;
  final String duration;
  final int bpm;
  final String rating;
  final String story;
  final String history;
  final String culturalSignificance;
  final String performanceStyle;
  final List<String> interestingFacts;
  final String musicNote;
  final List<Color> gradientColors;
  final List<DanceStep> steps;
  final List<DanceVideo> videos;
  final List<String> relatedDanceIds;
  final bool isFeatured;
  final String artworkKey;
  final String? kathakComparison;
  final String? photoUrl;

  static const Map<String, String> _defaultPhotos = {
    'garba': 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3c/Garba_Dance_Gujarat.jpg/640px-Garba_Dance_Gujarat.jpg',
    'bhangra': 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9b/Bhangra_dance.jpg/640px-Bhangra_dance.jpg',
    'ghoomar': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Ghoomar_dance.jpg/640px-Ghoomar_dance.jpg',
    'bihu': 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/63/Bihu_dance_Assam.jpg/640px-Bihu_dance_Assam.jpg',
    'lavani': 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/88/Lavani_Dance.jpg/640px-Lavani_Dance.jpg',
    'kalbelia': 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Kalbelia_dance_Rajasthan.jpg/640px-Kalbelia_dance_Rajasthan.jpg',
    'theyyam': 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b7/Theyyam_Kerala.jpg/640px-Theyyam_Kerala.jpg',
    'flamenco': 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Flamenco_dance_Seville.jpg/640px-Flamenco_dance_Seville.jpg',
    'irish_dance': 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4a/Irish_step_dance.jpg/640px-Irish_step_dance.jpg',
    'hula': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/59/Hula_dancers_Hawaii.jpg/640px-Hula_dancers_Hawaii.jpg',
    'tango': 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/26/Tango_Buenos_Aires.jpg/640px-Tango_Buenos_Aires.jpg',
    'samba': 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1e/Samba_Rio_Carnival.jpg/640px-Samba_Rio_Carnival.jpg',
    'hopak': 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0a/Hopak_Virsky.jpg/640px-Hopak_Virsky.jpg',
    'dragon_dance': 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/84/Chinese_Dragon_Dance.jpg/640px-Chinese_Dragon_Dance.jpg',
    'haka': 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a3/Maori_Haka.jpg/640px-Maori_Haka.jpg',
  };

  String get imageUrl =>
      photoUrl ??
      _defaultPhotos[id] ??
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3c/Garba_Dance_Gujarat.jpg/640px-Garba_Dance_Gujarat.jpg';

  static const Map<String, String> _countryFlags = {
    'India': '🇮🇳',
    'Spain': '🇪🇸',
    'Ireland': '🇮🇪',
    'USA (Hawaii)': '🇺🇸',
    'Argentina': '🇦🇷',
    'Brazil': '🇧🇷',
    'China': '🇨🇳',
    'Ukraine': '🇺🇦',
    'New Zealand': '🇳🇿',
    'Lebanon': '🇱🇧',
    'Ghana': '🇬🇭',
    'Japan': '🇯🇵',
    'Mexico': '🇲🇽',
    'Scotland': '🏴󠁧󠁢󠁳󠁣󠁴󠁿',
  };

  String get countryFlag => _countryFlags[country] ?? '🌍';
}

const List<FolkDance> kMoviraDances = [
  FolkDance(
    id: 'garba',
    name: 'Garba',
    country: 'India',
    state: 'Gujarat',
    region: 'South Asia',
    category: 'Devotional',
    culture: 'Gujarati Navratri',
    costume: 'Mirrored Chaniya Choli, Kediyu & Embroidered Dupatta',
    costumeDetails:
        'Women wear flared mirrored Chaniya Cholis paired with embroidered dupattas and oxidized silver jewelry. Men wear crisp pleated Kediyu tunics with dhoti trousers and festive turbans.',
    music: 'Dhol, Dholak, Manjira & Claps',
    instruments: ['Dhol', 'Dholak', 'Manjira', 'Tabla', 'Harmonium', 'Hand Claps'],
    origin: 'Gujarat, India',
    geoLocation: 'Western India · Saurashtra, Ahmedabad & Vadodara (22.2587° N, 71.1924° E)',
    shortDescription: 'Joyful Navratri circle dance with rhythmic claps around a glowing lamp.',
    level: 'Beginner',
    duration: '18 min',
    bpm: 128,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'lotus',
    story:
        'A radiant circle dance performed around a sacred lamp during Navratri, symbolizing cosmic rhythm and joyful unity.',
    history:
        'Named after the Sanskrit word "garbha deep" (lamp inside a perforated clay pot), Garba evolved over centuries in Gujarat as a community evening ritual celebrating Goddess Durga across nine sacred nights.',
    culturalSignificance:
        'UNESCO recognized Garba of Gujarat on the Intangible Cultural Heritage list in 2023. The circular flow honors the continuous cycle of life, time, and harmony uniting all generations on one floor.',
    performanceStyle:
        'Counter-clockwise concentric circles synchronized to accelerating 6-beat and 8-beat clap patterns, sweeping wrist flourishes, and graceful pivoting turns that peak in energetic finale rounds.',
    interestingFacts: [
      'UNESCO inscribed Garba of Gujarat as Intangible Cultural Heritage in 2023.',
      'Traditional performances can run non-stop until dawn during all 9 nights of Navratri.',
      'The glowing clay pot in the center symbolizes divine light and life energy.',
    ],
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
    videos: [
      DanceVideo(
        title: 'Traditional Navratri Garba Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:15',
        durationSeconds: 255,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=traditional+navratri+garba+dance+performance',
      ),
      DanceVideo(
        title: '10 Basic Garba Steps for Beginners',
        channel: 'YouTube · Guided Practice',
        duration: '06:30',
        durationSeconds: 390,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=garba+10+basic+steps+tutorial+beginners',
      ),
      DanceVideo(
        title: '3-Taali & Dodhiya Footwork Drill',
        channel: 'YouTube · Step Tutorial',
        duration: '05:10',
        durationSeconds: 310,
        type: 'Tutorial',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=3+taali+garba+dodhiya+tutorial',
      ),
    ],
    relatedDanceIds: ['ghoomar', 'bhangra', 'thiruvathira'],
  ),
  FolkDance(
    id: 'bhangra',
    name: 'Bhangra',
    country: 'India',
    state: 'Punjab',
    region: 'South Asia',
    category: 'Harvest',
    culture: 'Punjabi Vaisakhi Harvest',
    costume: 'Turban, Embroidered Vest, Lungi & Vibrant Dupatta',
    costumeDetails:
        'Dancers wear radiant mustard, violet, and magenta kurtas, embroidered waistcoats (jugis), patterned lungis or salwars, and tall fanned turbans (pagris) symbolizing pride and joy.',
    music: 'Dhol, Tumbi, Algoza & Chimta',
    instruments: ['Dhol', 'Tumbi', 'Algoza', 'Chimta', 'Dhad', 'Sarangi'],
    origin: 'Punjab, India',
    geoLocation: 'Northern India · Majha, Doaba & Malwa Plains (31.1471° N, 75.3412° E)',
    shortDescription: 'High-energy harvest celebration powered by booming dhol beats and leaps.',
    level: 'Beginner',
    duration: '15 min',
    bpm: 142,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'drum',
    story:
        'Celebratory Punjabi harvest folk dance radiating vibrant joy through bouncing shoulders and soaring arms.',
    history:
        'Rooted in rural Punjab as farmers celebrated bountiful wheat harvests during Vaisakhi, Bhangra absorbed folk acrobatic traditions and evolved into a beloved global fitness and stage art.',
    culturalSignificance:
        'Embodies communal gratitude, warmth, and resilience. Today Bhangra unites weddings, festivals, and global university competitions around the shared pulse of the dhol.',
    performanceStyle:
        'Explosive shoulder bounces (modhas), wide diagonal arm reaches, buoyant knee lifts, and joyful "hoi!" callouts synchronized tightly to changing dhol rhythms.',
    interestingFacts: [
      'A single intense Bhangra routine rivals sprinting in cardio energy expenditure.',
      'Traditional props include the saap (expandable wooden clapper) and khunda staff.',
      'The word Bhangra refers historically to the joy of harvesting golden wheat fields.',
    ],
    musicNote: 'Powered by the unmistakable dhol heartbeat and high-spirited folk melodies.',
    gradientColors: [Color(0xFF2E1065), Color(0xFF5B21B6), Color(0xFF9333EA)],
    steps: [
      DanceStep(title: 'Shoulder Bounce', description: 'Pulse both shoulders lightly on every beat.'),
      DanceStep(title: 'Harvest Reach', description: 'Extend arms skyward diagonally with open palms.'),
      DanceStep(title: 'Punjab Side Kick', description: 'Alternate heel taps synced to the bass.'),
      DanceStep(title: 'Spin & Celebrate', description: 'Finish each phrase with a buoyant clap turn.'),
    ],
    videos: [
      DanceVideo(
        title: 'Live Vaisakhi Bhangra Stage Show',
        channel: 'YouTube · Cultural Showcase',
        duration: '03:50',
        durationSeconds: 230,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=traditional+bhangra+vaisakhi+performance',
      ),
      DanceVideo(
        title: 'Single Dhamaal Step-by-Step Practice',
        channel: 'YouTube · Guided Practice',
        duration: '05:45',
        durationSeconds: 345,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=bhangra+single+dhamaal+beginner+tutorial',
      ),
      DanceVideo(
        title: 'Beginner Bhangra Footwork & Shoulders',
        channel: 'YouTube · Step Tutorial',
        duration: '04:40',
        durationSeconds: 280,
        type: 'Tutorial',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=beginner+bhangra+footwork+shoulder+bounce+tutorial',
      ),
    ],
    relatedDanceIds: ['garba', 'bihu', 'kpanlogo'],
  ),
  FolkDance(
    id: 'ghoomar',
    name: 'Ghoomar',
    country: 'India',
    state: 'Rajasthan',
    region: 'South Asia',
    category: 'Festival',
    culture: 'Rajasthani Rajput & Bhil Heritage',
    costume: 'Embroidered Ghagra Skirt, Odhni Veil & Silver Jewelry',
    costumeDetails:
        'Voluminous pleated ghagra skirts trimmed with gota-patti zari, fitted cholis, sheer odhni veils draped gracefully over the head, and heirloom borla forehead ornaments.',
    music: 'Dholak, Harmonium, Sarangi & Folk Ballads',
    instruments: ['Dholak', 'Harmonium', 'Sarangi', 'Khartal', 'Manjira'],
    origin: 'Rajasthan, India',
    geoLocation: 'Northwest India · Jaipur, Udaipur & Jodhpur (27.0238° N, 74.2179° E)',
    shortDescription: 'Graceful royal pirouettes showcasing swirling embroidered ghagra skirts.',
    level: 'Intermediate',
    duration: '20 min',
    bpm: 108,
    rating: '4.8',
    isFeatured: true,
    artworkKey: 'lotus',
    story:
        'Originating in the royal courts of Rajasthan, Ghoomar enchants audiences with hypnotic circular turns and delicate hand poise.',
    history:
        'Originally performed by the Bhil tribe to honor Goddess Saraswati, Ghoomar was later embraced by Rajput royal households and woven into weddings and auspicious festivals.',
    culturalSignificance:
        'Celebrates grace, hospitality, and royal heritage across Rajasthan. Brides traditionally perform Ghoomar to welcome new bonds of family and community.',
    performanceStyle:
        'Flowing clockwise and counter-clockwise pirouettes (ghoomna) where skirt pleats bloom like lotus petals, paired with subtle foot slides and poised finger waves.',
    interestingFacts: [
      'A classic Ghoomar ghagra can contain over 12 meters of hand-dyed fabric.',
      'The name comes from "ghoomna" — meaning to twirl smoothly in circles.',
      'Dancers keep the upper body serene even during rapid continuous spins.',
    ],
    musicNote: 'Accompanied by dholak drums, harmonium, and soulful Rajasthani folk ballads.',
    gradientColors: [Color(0xFF4A044E), Color(0xFF7E22CE), Color(0xFFA855F7)],
    steps: [
      DanceStep(title: 'Skirt Hold Poise', description: 'Hold skirt sides delicately keeping elbows softly lifted.'),
      DanceStep(title: 'Quarter Turn Drift', description: 'Rotate smoothly on ball of foot across four gentle beats.'),
      DanceStep(title: 'Veil Wrist Wave', description: 'Trace soft curves near shoulders with relaxed wrists.'),
      DanceStep(title: 'Royal Spin Settle', description: 'Flow into a poised sway facing the center.'),
    ],
    videos: [
      DanceVideo(
        title: 'Royal Rajasthani Ghoomar Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:20',
        durationSeconds: 260,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=traditional+rajasthani+ghoomar+performance',
      ),
      DanceVideo(
        title: 'Ghoomar Turns & Footwork Practice',
        channel: 'YouTube · Guided Practice',
        duration: '06:00',
        durationSeconds: 360,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=rajasthani+ghoomar+dance+tutorial+beginner+steps',
      ),
      DanceVideo(
        title: 'Rajputi Hand Gestures & Veil Poise',
        channel: 'YouTube · Step Tutorial',
        duration: '04:55',
        durationSeconds: 295,
        type: 'Tutorial',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=ghoomar+hand+movements+tutorial',
      ),
    ],
    relatedDanceIds: ['garba', 'thiruvathira', 'folklorico'],
  ),
  FolkDance(
    id: 'bihu',
    name: 'Bihu',
    country: 'India',
    state: 'Assam',
    region: 'South Asia',
    category: 'Harvest',
    culture: 'Assamese Rongali Bihu Spring',
    costume: 'Muga Silk Mekhela Chador, Gamusa & Red Floral Motif',
    costumeDetails:
        'Golden Assamese Muga silk mekhela chadors embroidered with vivid crimson floral motifs, jasmine blossoms tucked into hair buns, and woven white-and-red gamusas.',
    music: 'Pepa Horn, Gogona, Dhol & Taal Cymbals',
    instruments: ['Pepa Horn', 'Gogona', 'Assamese Dhol', 'Taal', 'Toka'],
    origin: 'Assam, India',
    geoLocation: 'Northeast India · Brahmaputra Valley, Assam (26.2006° N, 92.9376° E)',
    shortDescription: 'Springtime festival dance marked by brisk steps and joyful hand flicks.',
    level: 'Beginner',
    duration: '16 min',
    bpm: 134,
    rating: '4.8',
    artworkKey: 'wave',
    story:
        'Performed during Rongali Bihu in Assam, this exuberant dance greets the Assamese New Year with youthful energy and nature songs.',
    history:
        'Bihu celebrates Assam’s agrarian calendar across three seasonal festivals, with Rongali Bihu in mid-April bringing villages together in open meadows to dance.',
    culturalSignificance:
        'Expresses renewal, gratitude to nature, and Assamese identity, welcoming spring rains and thriving tea and rice harvests.',
    performanceStyle:
        'Crisp brisk footwork, playful swaying hips, fluttering wrists, and rhythmic shoulder accents forming curving arcs and cheerful group rows.',
    interestingFacts: [
      'The pepa wind instrument is crafted traditionally from buffalo horn.',
      'Over 11,000 Bihu dancers set a Guinness World Record performing together in 2023.',
      'Songs often celebrate the cuckoo bird and blooming kopou orchids.',
    ],
    musicNote: 'Pepa buffalo-horn pipe, gogona jaw harp, and brisk dhol rhythms.',
    gradientColors: [Color(0xFF1E1B4B), Color(0xFF6D28D9), Color(0xFFC084FC)],
    steps: [
      DanceStep(title: 'Brisk Hip Sway', description: 'Shift weight rhythmically with light bouncy knees.'),
      DanceStep(title: 'Lotus Palm Flick', description: 'Flick fingertips playfully outward at shoulder height.'),
      DanceStep(title: 'Spring Circle Run', description: 'Glide in crisp tiny steps forming a joyful arc.'),
    ],
    videos: [
      DanceVideo(
        title: 'Rongali Bihu Festival Showcase',
        channel: 'YouTube · Cultural Showcase',
        duration: '03:45',
        durationSeconds: 225,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=assam+rongali+bihu+dance+performance',
      ),
      DanceVideo(
        title: 'Basic Bihu Steps Practice Session',
        channel: 'YouTube · Guided Practice',
        duration: '05:15',
        durationSeconds: 315,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=bihu+dance+basic+steps+tutorial+beginners',
      ),
    ],
    relatedDanceIds: ['bhangra', 'garba', 'bonodori'],
  ),
  FolkDance(
    id: 'karagattam',
    name: 'Karagattam',
    country: 'India',
    state: 'Tamil Nadu',
    region: 'South Asia',
    category: 'Devotional',
    culture: 'Tamil Mariamman Temple Tradition',
    costume: 'Decorated Floral Pot, Silk Sari & Ankle Ghungroo',
    costumeDetails:
        'Brightly woven silk attire or knee-length folk skirts with layered brass ankle bells (salangai), crowned by a towering floral brass pot adorned with a parrot ornament.',
    music: 'Thavil Drums, Nadaswaram & Urumi',
    instruments: ['Thavil', 'Nadaswaram', 'Urumi', 'Tavil', 'Cymbals'],
    origin: 'Tamil Nadu, India',
    geoLocation: 'Southern India · Thanjavur & Madurai (11.1271° N, 78.6569° E)',
    shortDescription: 'Poised ancient temple dance balancing a floral pot with agile footwork.',
    level: 'Advanced',
    duration: '22 min',
    bpm: 118,
    rating: '4.9',
    artworkKey: 'lotus',
    story:
        'A revered Tamil folk art dedicated to rain goddess Mariamman, blending astonishing balance with expressive rhythm.',
    history:
        'Practiced across Tamil temple villages for centuries, Karagattam evolved into two branches: Aatta Karagam (festival performance) and Sakthi Karagam (sacred temple procession).',
    culturalSignificance:
        'Offers prayers for rain, fertility, and village protection while celebrating remarkable athletic poise and devotion.',
    performanceStyle:
        'Dancers glide, kneel, spin, and even ascend steps while keeping the unattached floral pot perfectly level atop the head.',
    interestingFacts: [
      'A decorative metal parrot often crowns the very tip of the balanced pot.',
      'Traditional performers train for years to balance weighted pots without using their hands.',
    ],
    musicNote: 'Percussive thavil drums and soaring nadaswaram reeds set a festive pulse.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF4C1D95), Color(0xFF7C3AED)],
    steps: [
      DanceStep(title: 'Centered Crown Balance', description: 'Align ears, shoulders, and spine in quiet stillness.'),
      DanceStep(title: 'Grounded Heel Glide', description: 'Travel softly without bobbing the upper torso.'),
      DanceStep(title: 'Circular Shoulder Frame', description: 'Rotate arms gracefully while keeping focus steady.'),
    ],
    videos: [
      DanceVideo(
        title: 'Tamil Nadu Karagattam Temple Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:05',
        durationSeconds: 245,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=tamil+nadu+karagattam+folk+dance+performance',
      ),
      DanceVideo(
        title: 'Karagattam Balance & Footwork Drill',
        channel: 'YouTube · Guided Practice',
        duration: '04:50',
        durationSeconds: 290,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=karagattam+dance+steps+tutorial',
      ),
    ],
    relatedDanceIds: ['thiruvathira', 'garba', 'ghoomar'],
  ),
  FolkDance(
    id: 'thiruvathira',
    name: 'Thiruvathira',
    country: 'India',
    state: 'Kerala',
    region: 'South Asia',
    category: 'Ceremonial',
    culture: 'Malayalam Onam & Thiruvathira',
    costume: 'Ivory & Gold Kasavu Saree with Jasmine Gajra',
    costumeDetails:
        'Crisp off-white Kerala kasavu sarees bordered with gleaming metallic gold zari, traditional mundum neriyathum draping, and fragrant fresh jasmine garlands woven around the hair.',
    music: 'Kaikottikali Verses, Elathalam Cymbals & Claps',
    instruments: ['Elathalam', 'Hand Claps', 'Vocal Chorus', 'Idakka'],
    origin: 'Kerala, India',
    geoLocation: 'Southwest India · Kochi, Thrissur & Travancore (10.8505° N, 76.2711° E)',
    shortDescription: 'Serene lamp-lit circle dance of graceful claps and lotus hand gestures.',
    level: 'Beginner',
    duration: '14 min',
    bpm: 92,
    rating: '4.7',
    artworkKey: 'wave',
    story:
        'Danced in pristine ivory-and-gold kasavu sarees around a brass lamp, celebrating harmony and grace in Kerala.',
    history:
        'Traditionally staged during Onam and the auspicious Thiruvathira month, this lyrical circle dance traces roots to Kerala’s classical storytelling ballads.',
    culturalSignificance:
        'Symbolizes marital harmony, serenity, and sisterhood as women synchronize gentle steps and songs around a lit nilavilakku brass lamp.',
    performanceStyle:
        'Slow, meditative circular formations anchored by undulating torsos, synchronized bending claps, and poetic hand mudras.',
    interestingFacts: [
      'A lit brass nilavilakku lamp always marks the sacred center of the circle.',
      'Uniform white-and-gold sarees create a striking wave of gold under warm lamp light.',
    ],
    musicNote: 'Melodic Malayalam folk verses paced by gentle hand claps and soft cymbals.',
    gradientColors: [Color(0xFF2E1065), Color(0xFF6D28D9), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Lamp Salutation', description: 'Bow palms smoothly toward the central light.'),
      DanceStep(title: 'Flowing Step Clap', description: 'Step softly diagonally clapping at low chest level.'),
      DanceStep(title: 'Gentle Wave Turn', description: 'Revolve smoothly maintaining unified circle spacing.'),
    ],
    videos: [
      DanceVideo(
        title: 'Onam Thiruvathira Circle Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:30',
        durationSeconds: 270,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kerala+thiruvathira+dance+onam+performance',
      ),
      DanceVideo(
        title: 'Thiruvathira Basic Claps & Waves Practice',
        channel: 'YouTube · Guided Practice',
        duration: '05:20',
        durationSeconds: 320,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=thiruvathira+basic+steps+tutorial+beginners',
      ),
    ],
    relatedDanceIds: ['karagattam', 'garba', 'bonodori'],
  ),
  FolkDance(
    id: 'flamenco',
    name: 'Flamenco',
    country: 'Spain',
    state: 'Andalusia',
    region: 'Europe',
    category: 'Festival',
    culture: 'Andalusian Romani & Spanish',
    costume: 'Ruffled Bata de Cola Dress, Shawl & Hair Comb',
    costumeDetails:
        'Sculpted flamenco dresses layered with ruffled flounces (volantes), fringed silk Manila shawls, decorative peineta combs, bold flowers, and nail-studded leather taconeo shoes.',
    music: 'Acoustic Guitar, Palmas Claps & Cajón',
    instruments: ['Flamenco Guitar', 'Palmas Claps', 'Cajón', 'Castanets'],
    origin: 'Andalusia, Spain',
    geoLocation: 'Southern Spain · Seville, Córdoba & Granada (37.3891° N, 5.9845° W)',
    shortDescription: 'Passionate Spanish expression fusing poetic wrists and percussive heels.',
    level: 'Intermediate',
    duration: '24 min',
    bpm: 112,
    rating: '4.8',
    isFeatured: true,
    artworkKey: 'fan',
    kathakComparison:
        'Historians trace Flamenco’s Romani roots back to northern India: both Flamenco zapateado and Kathak tatkar turn the dancer’s feet into a percussive instrument, while spiraling giros echo Kathak chakkars and duende mirrors abhinaya.',
    story:
        'Born at Andalusian cultural crossroads, Flamenco fuses noble posture, expressive wrist spirals, and percussive footwork.',
    history:
        'Shaped in southern Spain by Gitano (Romani), Moorish, Sephardic, and Andalusian communities, Flamenco emerged from intimate family gatherings into iconic world stages.',
    culturalSignificance:
        'Designated UNESCO Intangible Cultural Heritage in 2010. Its soul ("duende") transforms deep emotion into poetic rhythm and proud posture.',
    performanceStyle:
        'Combines dramatic sculpted arm arcs (braceo), spiraling wrists (floreo), crisp rhythmic hand clapping (palmas), and percussive heel strikes (zapateado).',
    interestingFacts: [
      'UNESCO added Flamenco to the Intangible Cultural Heritage list in 2010.',
      'Over 50 distinct rhythmic styles ("palos") exist within the Flamenco family.',
      'Heel shoes contain tiny nails at toes and heels to amplify crisp rhythmic echoes.',
    ],
    musicNote:
        'Anchored by the 12-beat compás, acoustic guitar rasgueado, and crisp palmas.',
    gradientColors: [Color(0xFF4C1D95), Color(0xFF7C3AED), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Noble Posture', description: 'Lift sternum tall and frame elbows cleanly.'),
      DanceStep(title: 'Floreo Wrist Spiral', description: 'Rotate wrists like unfolding petals.'),
      DanceStep(title: 'Golpe Accent Step', description: 'Strike flat foot gently on beats 1 and 4.'),
      DanceStep(title: 'Shoulder Frame Turn', description: 'Pivot cleanly with focused head spotting.'),
    ],
    videos: [
      DanceVideo(
        title: 'Seville Tablao Flamenco Showcase',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:10',
        durationSeconds: 250,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=seville+tablao+flamenco+traditional+performance',
      ),
      DanceVideo(
        title: 'Flamenco Basics & Taconeo Practice',
        channel: 'YouTube · Guided Practice',
        duration: '07:05',
        durationSeconds: 425,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=flamenco+basics+for+beginners+tutorial+taconeo',
      ),
    ],
    relatedDanceIds: ['folklorico', 'samba', 'ghoomar'],
  ),
  FolkDance(
    id: 'kpanlogo',
    name: 'Kpanlogo',
    country: 'Ghana',
    state: 'Greater Accra',
    region: 'West Africa',
    category: 'Social',
    culture: 'Ga Community Heritage',
    costume: 'Handwoven Kente Cloth Wrap & Beaded Accents',
    costumeDetails:
        'Vibrantly striped handwoven Kente cloth wraps, lightweight linen tunics allowing expressive torso ripples, and rhythmic glass bead belts accenting every hip pulse.',
    music: 'Kpanlogo Drums, Gankogui Bell & Shekere',
    instruments: ['Kpanlogo Drums', 'Gankogui Bell', 'Shekere', 'Axatse Rattle'],
    origin: 'Accra, Ghana',
    geoLocation: 'West Africa · Accra Coastline, Ghana (5.6037° N, 0.1870° W)',
    shortDescription: 'Vibrant West African polyrhythms blending grounded grooves and storytelling.',
    level: 'Intermediate',
    duration: '20 min',
    bpm: 124,
    rating: '4.8',
    isFeatured: true,
    artworkKey: 'drum',
    story:
        'Rooted in Ga heritage in Ghana, Kpanlogo fuses grounded West African hip polyrhythms with expressive community storytelling.',
    history:
        'Created in the early 1960s by Ga youth in Accra, Kpanlogo blended ancient ceremonial rhythms with joyful modern social celebration.',
    culturalSignificance:
        'Celebrates creative freedom, unity, and call-and-response dialogue between drummers and dancers.',
    performanceStyle:
        'Low earthy knee bends, syncopated hip and ribcage isolations, playful call-and-response jumps, and expressive facial storytelling.',
    interestingFacts: [
      'Named after a lively Ga folk legend about three friends exploring rhythmic music.',
      'The double metallic gankogui bell anchors every drummer in the ensemble.',
    ],
    musicNote: 'Interlocking bell patterns guide three talking drums in syncopated layers.',
    gradientColors: [Color(0xFF22083D), Color(0xFF6D28D9), Color(0xFFC084FC)],
    steps: [
      DanceStep(title: 'Grounded Stance', description: 'Bend knees low with balanced weight over mid-foot.'),
      DanceStep(title: 'Bell Rhythm Step', description: 'Step side-touch in sync with the metallic bell.'),
      DanceStep(title: 'Ribcage Ripple', description: 'Flow smoothly from hips through mid-back.'),
    ],
    videos: [
      DanceVideo(
        title: 'Accra Kpanlogo Drum & Dance Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:00',
        durationSeconds: 240,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=ghana+kpanlogo+dance+and+drum+performance',
      ),
      DanceVideo(
        title: 'Kpanlogo Polyrhythm Footwork Practice',
        channel: 'YouTube · Guided Practice',
        duration: '05:40',
        durationSeconds: 340,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kpanlogo+dance+tutorial+beginner+steps',
      ),
    ],
    relatedDanceIds: ['samba', 'bhangra', 'ceilidh'],
  ),
  FolkDance(
    id: 'bonodori',
    name: 'Bon Odori',
    country: 'Japan',
    state: 'Kyoto',
    region: 'East Asia',
    category: 'Ceremonial',
    culture: 'Japanese Obon Summer Festival',
    costume: 'Cotton Yukata Robe, Obi Sash & Folding Fan',
    costumeDetails:
        'Breezy indigo, lavender, or floral cotton yukata robes secured with crisp obi sashes, paired with decorative wooden geta sandals and folding sensu fans.',
    music: 'Taiko Drums, Shinobue Flute & Shamisen',
    instruments: ['Taiko Drums', 'Shinobue Flute', 'Shamisen', 'Hand Claps'],
    origin: 'Kyoto, Japan',
    geoLocation: 'East Asia · Kyoto & Nationwide Shrines, Japan (35.0116° N, 135.7681° E)',
    shortDescription: 'Serene lantern-lit summer dance inspired by gentle waves and moonlight.',
    level: 'Beginner',
    duration: '14 min',
    bpm: 96,
    rating: '4.9',
    artworkKey: 'wave',
    story:
        'Danced beneath glowing lanterns during summer Obon festivals, inspired by waves, moon, and breeze.',
    history:
        'With origins spanning over 500 years in Buddhist Obon remembrance traditions, Bon Odori evolved into a joyful nationwide summer gathering.',
    culturalSignificance:
        'Honors ancestors and welcomes loved ones in a calm, inclusive circle open to locals and visitors alike.',
    performanceStyle:
        'Soft gliding heels, symbolic hand mime echoing rowing, harvesting, and lantern pushing performed around a central wooden yagura drum tower.',
    interestingFacts: [
      'Every prefecture in Japan has its own beloved regional Bon Odori choreography.',
      'Glowing paper lanterns radiate overhead from a raised central drum stage (yagura).',
    ],
    musicNote: 'Steady taiko drum heartbeat woven with nostalgic bamboo flute melodies.',
    gradientColors: [Color(0xFF312E81), Color(0xFF6D28D9), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Lantern Push', description: 'Slide forward tracing a soft crescent arc.'),
      DanceStep(title: 'Harvest Wave', description: 'Sweep wrists gently downward like brushing stalks.'),
      DanceStep(title: 'Moonlight Clap', description: 'Draw hands together before gazing upward.'),
      DanceStep(title: 'Circle Glide', description: 'Keep transitions fluid around the lantern ring.'),
    ],
    videos: [
      DanceVideo(
        title: 'Kyoto Summer Obon Lantern Dance',
        channel: 'YouTube · Cultural Showcase',
        duration: '03:55',
        durationSeconds: 235,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kyoto+bon+odori+summer+festival+dance',
      ),
      DanceVideo(
        title: 'Easy Bon Odori Circle Steps Tutorial',
        channel: 'YouTube · Guided Practice',
        duration: '05:00',
        durationSeconds: 300,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=bon+odori+dance+tutorial+easy+steps',
      ),
    ],
    relatedDanceIds: ['thiruvathira', 'bihu', 'garba'],
  ),
  FolkDance(
    id: 'folklorico',
    name: 'Folklórico',
    country: 'Mexico',
    state: 'Jalisco',
    region: 'Latin America',
    category: 'Festival',
    culture: 'Mexican Mestizo & Mariachi Heritage',
    costume: 'Pleated Ribbon Skirt, Charro Suit & Braided Hair',
    costumeDetails:
        'Kaleidoscopic full-circle satin skirts striped with vivid ribbons, embroidered blouses, woven flower crowns, and silver-trimmed black charro suits with wide sombreros.',
    music: 'Mariachi Violins, Trumpets, Vihuela & Guitarron',
    instruments: ['Mariachi Violin', 'Trumpet', 'Vihuela', 'Guitarrón', 'Harp'],
    origin: 'Jalisco, Mexico',
    geoLocation: 'Latin America · Guadalajara & Jalisco, Mexico (20.6597° N, 103.3496° W)',
    shortDescription: 'Radiant swirling ribbon skirts paired with crisp mariachi heel stamps.',
    level: 'Advanced',
    duration: '26 min',
    bpm: 132,
    rating: '4.9',
    artworkKey: 'fan',
    story:
        'Ballet Folklórico bursts onto the stage with painted ribbon skirts forming radiant flowers in motion.',
    history:
        'Popularized internationally by choreographer Amalia Hernández in the 1950s, it brings together indigenous, Spanish, and Afro-Mexican regional traditions.',
    culturalSignificance:
        'Showcases regional pride across Mexico’s 32 states through dazzling textiles, soaring mariachi music, and crisp rhythmic storytelling.',
    performanceStyle:
        'Pairs booming rapid zapateado heel percussion with huge billowing figure-eight skirt sweeps (faldeo) and exuberant partner flirting.',
    interestingFacts: [
      'A single Jalisco ribbon skirt can weigh over 6 pounds when in full spin.',
      'Shoes feature hammered heel nails similar to Flamenco for resonant stage percussion.',
    ],
    musicNote: 'Accompanied by spirited mariachi violins, trumpets, and vihuelas.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF86198F), Color(0xFF7C3AED)],
    steps: [
      DanceStep(title: 'Ribbon Skirt Lift', description: 'Hold hem cleanly at shoulder width.'),
      DanceStep(title: 'Zapateado Triad', description: 'Articulate heel, flat, heel cleanly beneath center.'),
      DanceStep(title: 'Figure-Eight Faldeo', description: 'Sweep billowing pleated arcs smoothly.'),
    ],
    videos: [
      DanceVideo(
        title: 'Ballet Folklórico de Jalisco Showcase',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:25',
        durationSeconds: 265,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=ballet+folklorico+jalisco+performance',
      ),
      DanceVideo(
        title: 'Faldeo Skirt & Zapateado Practice',
        channel: 'YouTube · Guided Practice',
        duration: '06:15',
        durationSeconds: 375,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=folklorico+faldeo+zapateado+tutorial+beginners',
      ),
    ],
    relatedDanceIds: ['flamenco', 'ghoomar', 'samba'],
  ),
  FolkDance(
    id: 'ceilidh',
    name: 'Scottish Ceilidh',
    country: 'Scotland',
    state: 'Highlands',
    region: 'Europe',
    category: 'Social',
    culture: 'Scottish Gaelic Highland Tradition',
    costume: 'Tartan Kilt, Sporran, Tartan Sash & Ghillies',
    costumeDetails:
        'Heritage wool clan tartans worn as pleated kilts with leather sporrans or draped sashes over crisp blouses, finished with soft laced ghillie dance shoes.',
    music: 'Fiddle, Accordion, Bagpipes & Snare Drum',
    instruments: ['Fiddle', 'Accordion', 'Bagpipes', 'Snare Drum', 'Bodhrán'],
    origin: 'Highlands, Scotland',
    geoLocation: 'Northern Europe · Scottish Highlands & Edinburgh (57.4778° N, 4.2247° W)',
    shortDescription: 'Lively Highland partner reels with joyful skips and fiddle harmonies.',
    level: 'Beginner',
    duration: '17 min',
    bpm: 122,
    rating: '4.7',
    artworkKey: 'drum',
    story:
        'A heartwarming Highland gathering uniting generations through upbeat group reels and welcoming laughter.',
    history:
        'Originating from the Gaelic word "cèilidh" meaning a social visit, evenings traditionally featured storytelling, Gaelic singing, fiddle tunes, and spontaneous dances.',
    culturalSignificance:
        'Remains the centerpiece of Scottish weddings, Hogmanay New Year festivities, and community nights welcoming every newcomer.',
    performanceStyle:
        'Fast partner turns, interlocking elbow swings, lively skipping steps, and joyful long-line reels such as Strip the Willow and The Gay Gordons.',
    interestingFacts: [
      'A "caller" guides every newcomer through the steps live so anyone can join in.',
      'Traditional clan tartans visually represent centuries of Scottish family heritage.',
    ],
    musicNote: 'Energetic Scottish fiddles, accordions, and crisp snare pulses.',
    gradientColors: [Color(0xFF1E1B4B), Color(0xFF5B21B6), Color(0xFF8B5CF6)],
    steps: [
      DanceStep(title: 'Skip-Change Step', description: 'Light brisk forward skip leading with arched toe.'),
      DanceStep(title: 'Partner Arm Swing', description: 'Link elbows for a brisk clockwise reel turn.'),
      DanceStep(title: 'Strip the Willow', description: 'Weave smoothly down the facing group lines.'),
    ],
    videos: [
      DanceVideo(
        title: 'Highland Ceilidh Live Band Gathering',
        channel: 'YouTube · Cultural Showcase',
        duration: '03:40',
        durationSeconds: 220,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=scottish+ceilidh+dance+performance',
      ),
      DanceVideo(
        title: 'Gay Gordons & Skip-Change Practice',
        channel: 'YouTube · Guided Practice',
        duration: '05:05',
        durationSeconds: 305,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=scottish+ceilidh+basic+steps+tutorial',
      ),
    ],
    relatedDanceIds: ['bhangra', 'flamenco', 'kpanlogo'],
  ),
  FolkDance(
    id: 'samba',
    name: 'Samba de Roda',
    country: 'Brazil',
    state: 'Bahia',
    region: 'Latin America',
    category: 'Social',
    culture: 'Afro-Brazilian Bahian Tradition',
    costume: 'Lace Baiana Dress, Headwrap & Colorful Beads',
    costumeDetails:
        'Crisp flowing white lace Baiana skirts, intricately tied turbans (torços), layered wooden and ceramic necklaces, and lightweight comfortable dancing flats.',
    music: 'Pandeiro, Berimbau, Atabaque & Vocals',
    instruments: ['Pandeiro', 'Berimbau', 'Atabaque', 'Viola', 'Claps'],
    origin: 'Bahia, Brazil',
    geoLocation: 'South America · Recôncavo Baiano & Salvador, Brazil (12.9777° S, 38.5016° W)',
    shortDescription: 'Sunlit Afro-Brazilian circle groove driven by shimmering percussion.',
    level: 'Intermediate',
    duration: '19 min',
    bpm: 106,
    rating: '4.8',
    artworkKey: 'wave',
    story:
        'The soulful ancestor of modern Samba, celebrating community joy, rhythmic hand claps, and fluid footwork in Bahia.',
    history:
        'Developed in the 19th century by Afro-Brazilian communities in Bahia, Samba de Roda blended West-Central African ring dances with poetic Portuguese call-and-response songs.',
    culturalSignificance:
        'Proclaimed a UNESCO Masterpiece of Intangible Cultural Heritage in 2005, preserving Afro-Brazilian musicality and communal solidarity.',
    performanceStyle:
        'Participants clap around a lively circle as solo dancers glide into the center with feathery "miudinho" shuffling footwork before inviting the next dancer in.',
    interestingFacts: [
      'UNESCO recognized Samba de Roda in 2005 as Intangible Cultural Heritage.',
      'The playful "umbigada" gesture invites the next dancer into the center ring.',
    ],
    musicNote: 'Warm pandeiro tambourines, berimbau rhythms, and call-and-response vocals.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF6D28D9), Color(0xFFD946EF)],
    steps: [
      DanceStep(title: 'Miudinho Footwork', description: 'Shuffle light quick steps close to the ground.'),
      DanceStep(title: 'Hip Pulse Sync', description: 'Isolate hips gently with relaxed shoulders.'),
      DanceStep(title: 'Umbigada Greeting', description: 'Invite the next dancer into the joyful circle.'),
    ],
    videos: [
      DanceVideo(
        title: 'Bahia Samba de Roda Street Circle',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:05',
        durationSeconds: 245,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=bahia+samba+de+roda+traditional+performance',
      ),
      DanceVideo(
        title: 'Miudinho Footwork Beginner Practice',
        channel: 'YouTube · Guided Practice',
        duration: '05:35',
        durationSeconds: 335,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=samba+de+roda+miudinho+footwork+tutorial',
      ),
    ],
    relatedDanceIds: ['kpanlogo', 'folklorico', 'flamenco'],
  ),
  FolkDance(
    id: 'lavani',
    name: 'Lavani',
    country: 'India',
    state: 'Maharashtra',
    region: 'South Asia',
    category: 'Festival',
    culture: 'Marathi Dholki & Tamasha Heritage',
    costume: '9-Yard Nauvari Kashta Saree, Gajra & Kolhapuri Jewellery',
    costumeDetails:
        'Draped in a traditional nine-yard Nauvari silk saree tucked for agile footwork, paired with thick gold-rimmed bangles, a crescent chandrakor bindi, nath nose ring, and cascading jasmine gajra.',
    music: 'Dholki, Harmonium, Tabla & Ghungroo',
    instruments: ['Dholki', 'Harmonium', 'Tabla', 'Manjira', 'Ghungroo'],
    origin: 'Maharashtra, India',
    geoLocation: 'Western India · Pune, Solapur & Kolhapur, Maharashtra (19.7515° N, 75.7139° E)',
    shortDescription: 'Expressive Marathi rhythm pairing rapid dholki beats with dramatic abhinaya.',
    level: 'Intermediate',
    duration: '19 min',
    bpm: 130,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'fan',
    kathakComparison:
        'Historians trace Flamenco’s Romani roots back to northern India: both Flamenco zapateado and Kathak tatkar turn the dancer’s feet into a percussive instrument, while spiraling giros echo Kathak chakkars and duende mirrors abhinaya.',
    story:
        'Named from "Lavanya" (beauty), Lavani blends fierce rhythmic footwork, expressive eye glances, and witty Marathi folk poetry.',
    history:
        'Flourishing during the 18th-century Peshwa era in Maharashtra, Lavani evolved as both a spirited entertainment form for soldiers and an artistic pillar of Marathi Tamasha theatre.',
    culturalSignificance:
        'Celebrates feminine confidence, poetic storytelling, and Maharashtra’s vibrant musical heritage across Ganeshotsav and cultural stages.',
    performanceStyle:
        'Sharp hip accents, lightning-fast ghungroo heel taps, poised pallu holds, and vivid facial expressions synchronized to the dholki.',
    interestingFacts: [
      'The nine-yard Nauvari saree is draped like trousers to allow fearless leaps and turns.',
      'Traditional Lavani splits into Nirguni (philosophical) and Shringari (romantic) styles.',
    ],
    musicNote: 'Anchored by crisp dholki improvisations and expressive Marathi vocals.',
    gradientColors: [Color(0xFF4A044E), Color(0xFF701A75), Color(0xFF8B5CF6)],
    steps: [
      DanceStep(title: 'Nauvari Pallu Set', description: 'Hold saree edge cleanly with lifted chin and poised shoulders.'),
      DanceStep(title: 'Dholki Heel Tatkar', description: 'Strike crisp alternating heel beats in sync with the dholki.'),
      DanceStep(title: 'Chandrakor Glance', description: 'Coordinate expressive eye and eyebrow accents on beat 4.'),
    ],
    videos: [
      DanceVideo(
        title: 'Authentic Maharashtrian Lavani Showcase',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:10',
        durationSeconds: 250,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=authentic+maharashtrian+lavani+folk+dance+performance',
      ),
      DanceVideo(
        title: 'Lavani Basic Steps & Expressions Practice',
        channel: 'YouTube · Guided Practice',
        duration: '06:10',
        durationSeconds: 370,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=lavani+dance+tutorial+for+beginners+steps',
      ),
    ],
    relatedDanceIds: ['ghoomar', 'garba', 'fugdi'],
  ),
  FolkDance(
    id: 'dandiya_raas',
    name: 'Dandiya Raas',
    country: 'India',
    state: 'Gujarat',
    region: 'South Asia',
    category: 'Devotional',
    culture: 'Gujarati & Saurashtra Krishna Lila',
    costume: 'Embroidered Kediyu, Chaniya Choli & Painted Wooden Dandiyas',
    costumeDetails:
        'Mirror-worked Gujarati Chaniya Cholis and pleated Kediyu jackets paired with colorful lacquered bamboo sticks (dandiyas) often trimmed with tiny bells.',
    music: 'Dhol, Shehnai, Dholak & Stick Clacks',
    instruments: ['Dhol', 'Dholak', 'Shehnai', 'Manjira', 'Wooden Dandiyas'],
    origin: 'Gujarat, India',
    geoLocation: 'Western India · Saurashtra & Kutch, Gujarat (22.3039° N, 70.8022° E)',
    shortDescription: 'Sparkling Navratri stick-dance performed in synchronized partner circles.',
    level: 'Beginner',
    duration: '17 min',
    bpm: 136,
    rating: '4.9',
    artworkKey: 'drum',
    story:
        'Celebrated alongside Garba during Navratri, Dandiya Raas dramatizes the playful rhythmic mock-battle between Goddess Durga and Mahishasura.',
    history:
        'Rooted in ancient Raas traditions of Vrindavan and Saurashtra, the wooden sticks symbolize Goddess Durga’s swords clashing in joyful victory.',
    culturalSignificance:
        'Builds electric camaraderie as hundreds of partners strike sticks in crisp 4-beat, 8-beat, and 16-beat rotating rings.',
    performanceStyle:
        'Paired inner and outer circles rotating in opposite directions while striking high, low, and cross-body stick patterns.',
    interestingFacts: [
      'Dandiya sticks represent the symbolic swords of Goddess Durga.',
      'Unlike Garba (performed before aarti), Dandiya Raas traditionally begins after the evening aarti.',
    ],
    musicNote: 'Crisp wooden stick clicks locked tightly with fast Gujarati dhol grooves.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF5B21B6), Color(0xFFA855F7)],
    steps: [
      DanceStep(title: 'Four-Beat Stick Cross', description: 'Strike right sticks high, left sticks low, then double tap.'),
      DanceStep(title: 'Partner Circle Swap', description: 'Spin gracefully on beat 8 to meet the next partner.'),
      DanceStep(title: 'Ek-Taali Fast Finale', description: 'Accelerate into crisp single-beat alternating strikes.'),
    ],
    videos: [
      DanceVideo(
        title: 'Navratri Dandiya Raas Festival Night',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:00',
        durationSeconds: 240,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=navratri+dandiya+raas+traditional+performance',
      ),
      DanceVideo(
        title: 'Easy Dandiya Raas 8-Beat Stick Drill',
        channel: 'YouTube · Guided Practice',
        duration: '05:20',
        durationSeconds: 320,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=dandiya+raas+steps+tutorial+beginners',
      ),
    ],
    relatedDanceIds: ['garba', 'kolattam', 'ghoomar'],
  ),
  FolkDance(
    id: 'kalbelia',
    name: 'Kalbelia',
    country: 'India',
    state: 'Rajasthan',
    region: 'South Asia',
    category: 'Festival',
    culture: 'Thar Desert Kalbelia Nomad Heritage',
    costume: 'Black Mirror-Worked Ghagra, Angrakhi & Silver Filigree',
    costumeDetails:
        'Jet-black swirling skirts and odhni veils lavishly embroidered with silver threads, tiny mirrors, and red/gold borders that shimmer like desert stars.',
    music: 'Poongi Windpipe, Khanjari, Dholak & Manjira',
    instruments: ['Poongi', 'Khanjari', 'Dholak', 'Manjira', 'Morchang'],
    origin: 'Rajasthan, India',
    geoLocation: 'Northwest India · Thar Desert, Jaisalmer & Pushkar (26.9157° N, 70.9083° E)',
    shortDescription: 'UNESCO-listed desert dance mimicking the hypnotic grace of a cobra.',
    level: 'Advanced',
    duration: '21 min',
    bpm: 120,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'wave',
    story:
        'Created by the nomadic Kalbelia community of Rajasthan, this mesmerizing dance translates desert serpentine motion into dazzling acrobatics.',
    history:
        'Passed orally across generations of Kalbelia snake-charmer families, the dance gained global acclaim through legend Gulabo Sapera and UNESCO recognition in 2010.',
    culturalSignificance:
        'Inscribed on UNESCO’s Representative List of the Intangible Cultural Heritage of Humanity (2010) as a living expression of Thar desert nomadism.',
    performanceStyle:
        'Sinuous torso ripples, dizzying rapid black-skirt spins, backbends, and astonishing floor feats like picking up objects using only eyelids or lips.',
    interestingFacts: [
      'UNESCO recognized Kalbelia folk songs and dances in 2010.',
      'No written choreography exists — every generation improvises live to the poongi.',
    ],
    musicNote: 'Hypnotic poongi reed melodies driven by rapid khanjari tambourine rhythms.',
    gradientColors: [Color(0xFF1A0633), Color(0xFF581C87), Color(0xFF7C3AED)],
    steps: [
      DanceStep(title: 'Serpentine Torso Wave', description: 'Undulate ribs and shoulders smoothly without lifting heels.'),
      DanceStep(title: 'Thar Whirlwind Spin', description: 'Spot a fixed point while spinning rapidly in the black ghagra.'),
      DanceStep(title: 'Poongi Sway Pose', description: 'Sink into a supple side bend with poised cobra-hood palms.'),
    ],
    videos: [
      DanceVideo(
        title: 'UNESCO Kalbelia Dance of Rajasthan',
        channel: 'UNESCO ICH · Cultural Archive',
        duration: '04:35',
        durationSeconds: 275,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kalbelia+folk+songs+and+dances+of+rajasthan+unesco',
      ),
      DanceVideo(
        title: 'Kalbelia Spins & Torso Waves Tutorial',
        channel: 'YouTube · Guided Practice',
        duration: '05:50',
        durationSeconds: 350,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kalbelia+dance+steps+tutorial+rajasthan',
      ),
    ],
    relatedDanceIds: ['ghoomar', 'flamenco', 'garba'],
  ),
  FolkDance(
    id: 'theyyam',
    name: 'Theyyam',
    country: 'India',
    state: 'Kerala',
    region: 'South Asia',
    category: 'Devotional',
    culture: 'North Malabar Sacred Kaavu Tradition',
    costume: 'Towering Mudi Crown, Scarlet Silk & Intricate Face Paint',
    costumeDetails:
        'Monumental bamboo-and-cloth headdresses (mudi) up to 20 feet tall, blazing crimson and gold silk layers, silver chestplates, and hand-painted natural mineral facial art.',
    music: 'Chenda Drums, Elathalam Cymbals & Kuzhal Windpipe',
    instruments: ['Chenda', 'Elathalam', 'Kuzhal', 'Veekku Chenda'],
    origin: 'Kerala, India',
    geoLocation: 'Southwest India · Kannur & Kasaragod, North Kerala (11.8745° N, 75.3704° E)',
    shortDescription: 'Ancient sacred ritual theatre of North Kerala with towering crowns & chenda drums.',
    level: 'Advanced',
    duration: '25 min',
    bpm: 116,
    rating: '4.9',
    artworkKey: 'fan',
    story:
        'Derived from "Daivam" (God), Theyyam transforms the performer into a living deity blessing villages in sacred forest groves (kaavus).',
    history:
        'Rooted in over 1,500 years of Dravidian and tribal hero-worship in North Malabar, over 400 distinct Theyyam forms preserve local legends and oral epics.',
    culturalSignificance:
        'Transcends social barriers as communities gather in midnight torchlight to receive blessings, counsel, and justice from the living spirit.',
    performanceStyle:
        'Begins with quiet "Thottam" invocations and builds to thunderous chenda drum crescendos, majestic warrior leaps, and radiant firelight spins.',
    interestingFacts: [
      'Over 400 unique Theyyam deities exist, each with its own face-paint pattern and crown.',
      'Performers follow strict fasting and spiritual preparation before wearing the mudi.',
    ],
    musicNote: 'Thundering chenda percussion ensembles and piercing kuzhal windpipes.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF6B21A8), Color(0xFFC026D3)],
    steps: [
      DanceStep(title: 'Thottam Invocation Stance', description: 'Ground feet wide with calm, commanding sacred posture.'),
      DanceStep(title: 'Chenda Cadence Step', description: 'Step decisively in sync with rising chenda drum rolls.'),
      DanceStep(title: 'Mudi Crown Balance', description: 'Pivot slowly keeping spine vertical beneath the tall crown.'),
    ],
    videos: [
      DanceVideo(
        title: 'Theyyam: Sacred Ritual Dance of North Kerala',
        channel: 'YouTube · Cultural Documentary',
        duration: '05:15',
        durationSeconds: 315,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=theyyam+kerala+traditional+ritual+dance+performance',
      ),
      DanceVideo(
        title: 'Theyyam Chenda Rhythm & Movement Study',
        channel: 'CCRT India · Cultural Study',
        duration: '04:40',
        durationSeconds: 280,
        type: 'Tutorial',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=theyyam+dance+steps+and+chenda+rhythm',
      ),
    ],
    relatedDanceIds: ['thiruvathira', 'karagattam', 'chhau'],
  ),
  FolkDance(
    id: 'kummi',
    name: 'Kummi',
    country: 'India',
    state: 'Tamil Nadu',
    region: 'South Asia',
    category: 'Harvest',
    culture: 'Tamil Pongal & Village Festival Tradition',
    costume: 'Bright Kanjeevaram Half-Saree, Pavadai & Jasmine Flowers',
    costumeDetails:
        'Vibrant silk pavadai-davani half-sarees in violet, gold, and magenta borders, traditional temple bangles, and fresh jasmine garlands braided into long hair.',
    music: 'Hand Claps & Nattupura Kummi Padalgal Vocals',
    instruments: ['Hand Claps', 'Vocal Chorus', 'Parai (optional)'],
    origin: 'Tamil Nadu, India',
    geoLocation: 'Southern India · Madurai, Coimbatore & Kongu Nadu (11.0168° N, 76.9558° E)',
    shortDescription: 'Ancient Tamil circle dance driven purely by rhythmic clapping & folk songs.',
    level: 'Beginner',
    duration: '14 min',
    bpm: 110,
    rating: '4.8',
    artworkKey: 'lotus',
    story:
        'One of Tamil Nadu’s oldest village dances, Kummi predates complex musical instruments — relying on synchronized hand claps and lyrical folk singing.',
    history:
        'Mentioned in ancient Tamil Sangam literature, Kummi has been passed down through Pongal harvest gatherings, temple festivals, and family celebrations.',
    culturalSignificance:
        'Celebrates community solidarity, womanhood, and rural storytelling without needing any stage or expensive instruments.',
    performanceStyle:
        'Women form concentric rings, bending softly forward and sideways while clapping high, low, and with partners as tempo rises.',
    interestingFacts: [
      'Traditional Kummi uses zero instruments — only voice and clapping hands.',
      'Variations include Poonthatti Kummi (with flowers) and Deepa Kummi (with lamps).',
    ],
    musicNote: 'Call-and-response Tamil Nattupura Padalgal melodies paced by crisp claps.',
    gradientColors: [Color(0xFF2E1065), Color(0xFF6D28D9), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Pongal Circle Sway', description: 'Step diagonally right and left keeping knees bouncy.'),
      DanceStep(title: 'High-Low Clap Arc', description: 'Clap low toward the earth then high toward the sky.'),
      DanceStep(title: 'Partner Clap Turn', description: 'Face your neighbor for two crisp claps before rotating.'),
    ],
    videos: [
      DanceVideo(
        title: 'Traditional Tamil Nadu Kummi Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '03:55',
        durationSeconds: 235,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=tamil+nadu+folk+dance+kummi+performance',
      ),
      DanceVideo(
        title: 'Kummi Basic Claps & Circle Steps',
        channel: 'YouTube · Guided Practice',
        duration: '04:45',
        durationSeconds: 285,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kummi+dance+steps+for+beginners+tamil',
      ),
    ],
    relatedDanceIds: ['kolattam', 'karagattam', 'thiruvathira'],
  ),
  FolkDance(
    id: 'kolattam',
    name: 'Kolattam',
    country: 'India',
    state: 'Tamil Nadu',
    region: 'South Asia',
    category: 'Festival',
    culture: 'South Indian Stick-Dance Tradition',
    costume: 'Colorful Silk Pavadai, Temple Jewelry & Painted Kol Sticks',
    costumeDetails:
        'Vivid silk pavadai skirts or traditional dhotis paired with lacquered wooden sticks ("kol") about a foot long that ring crisply on impact.',
    music: 'Thavil, Udukkai, Harmonium & Kol Stick Beats',
    instruments: ['Kol Sticks', 'Thavil', 'Udukkai', 'Harmonium', 'Cymbals'],
    origin: 'Tamil Nadu, India',
    geoLocation: 'Southern India · Tamil Nadu & Andhra Pradesh (10.7905° N, 78.7047° E)',
    shortDescription: 'Energetic South Indian stick dance weaving geometric patterns & crisp rhythms.',
    level: 'Beginner',
    duration: '16 min',
    bpm: 126,
    rating: '4.8',
    artworkKey: 'drum',
    story:
        'From "Kol" (stick) and "Attam" (play/dance), Kolattam unites village youth and elders in dazzling geometric stick-clapping patterns.',
    history:
        'Referenced in medieval South Indian temple carvings and Krithis, Pinnal Kolattam even weaves colorful ribbons around a central maypole while dancing.',
    culturalSignificance:
        'Symbolizes precision, teamwork, and joyful festival harmony during Navaratri, Krishna Jayanti, and temple car processions.',
    performanceStyle:
        'Dancers form twin lines or counter-rotating circles, striking sticks overhead, behind the back, and with neighbors in accelerating rhythms.',
    interestingFacts: [
      'In "Pinnal Kolattam", dancers braid colorful ribbons onto a pole and unbraid them in reverse.',
      'Closely related to Gujarat’s Dandiya Raas in its use of twin wooden rhythm sticks.',
    ],
    musicNote: 'Crisp wooden kol strikes anchored by thavil drums and folk chorus.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF7C3AED), Color(0xFF8B5CF6)],
    steps: [
      DanceStep(title: 'Self-Strike Warmup', description: 'Tap your own sticks twice then open outward on beat 3.'),
      DanceStep(title: 'Cross-Partner Beat', description: 'Strike right-to-right then left-to-left with your partner.'),
      DanceStep(title: 'Pinnal Weave Step', description: 'Skip lightly in alternating in-and-out circle paths.'),
    ],
    videos: [
      DanceVideo(
        title: 'Tamil Nadu Pinnal Kolattam Showcase',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:15',
        durationSeconds: 255,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=tamil+nadu+kolattam+pinnal+kolattam+performance',
      ),
      DanceVideo(
        title: 'Kolattam Basic Stick Patterns Tutorial',
        channel: 'YouTube · Guided Practice',
        duration: '05:10',
        durationSeconds: 310,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kolattam+dance+steps+tutorial+beginners',
      ),
    ],
    relatedDanceIds: ['kummi', 'dandiya_raas', 'karagattam'],
  ),
  FolkDance(
    id: 'chhau',
    name: 'Chhau',
    country: 'India',
    state: 'West Bengal',
    region: 'South Asia',
    category: 'Festival',
    culture: 'Purulia, Seraikela & Mayurbhanj Heritage',
    costume: 'Ornate Expressive Mask, Brocade Tunic & Towering Plumes',
    costumeDetails:
        'Handcrafted papier-mâché Purulia masks adorned with peacock feathers and beadwork, paired with vibrant brocade skirts and martial ankle bells.',
    music: 'Dhol, Dhamsa Kettledrum, Shehnai & Jhumur',
    instruments: ['Dhamsa', 'Dhol', 'Shehnai', 'Bheri', 'Kansi'],
    origin: 'West Bengal, India',
    geoLocation: 'Eastern India · Purulia (WB), Seraikela (JH) & Mayurbhanj (OD) (23.3322° N, 86.3616° E)',
    shortDescription: 'UNESCO-listed martial-acrobatic mask dance dramatizing Indian epics.',
    level: 'Advanced',
    duration: '23 min',
    bpm: 130,
    rating: '4.9',
    artworkKey: 'fan',
    story:
        'Blending martial arts ("parikhanda"), temple storytelling, and soaring acrobatics, Chhau brings epics like the Ramayana to life under night skies.',
    history:
        'Developed across the tri-state Chota Nagpur plateau (Purulia, Seraikela, Mayurbhanj), Chhau evolved from royal martial drills into spring Chaitra Parva festivals.',
    culturalSignificance:
        'Inscribed on UNESCO’s Intangible Cultural Heritage list in 2010 as a bridge between folk vitality and classical Indian aesthetics.',
    performanceStyle:
        'Explosive mid-air somersaults, martial lunges, trembling shoulder isolations (chauk), and expressive torso tilts.',
    interestingFacts: [
      'UNESCO inscribed Chhau in 2010.',
      'Purulia & Seraikela Chhau use masks, while Mayurbhanj Chhau is performed unmasked.',
    ],
    musicNote: 'Thunderous dhamsa kettledrums paired with soaring shehnai melodies.',
    gradientColors: [Color(0xFF1E1B4B), Color(0xFF4C1D95), Color(0xFF7C3AED)],
    steps: [
      DanceStep(title: 'Chauk Martial Stance', description: 'Set a wide square knee bend with grounded heels.'),
      DanceStep(title: 'Gati Animal Stride', description: 'Mimic tiger or peacock strides using crisp hip shifts.'),
      DanceStep(title: 'Ufli Aerial Leap', description: 'Spring cleanly upward with arms framing a warrior arc.'),
    ],
    videos: [
      DanceVideo(
        title: 'Purulia Chhau Mask Dance Performance',
        channel: 'UNESCO ICH · Cultural Archive',
        duration: '04:50',
        durationSeconds: 290,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=purulia+chhau+dance+unesco+performance',
      ),
      DanceVideo(
        title: 'Chhau Basic Stances & Chauk Drill',
        channel: 'CCRT India · Practice Guide',
        duration: '05:25',
        durationSeconds: 325,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=chhau+dance+basic+steps+tutorial',
      ),
    ],
    relatedDanceIds: ['theyyam', 'bhangra', 'kalbelia'],
  ),
  FolkDance(
    id: 'rouf',
    name: 'Rouf',
    country: 'India',
    state: 'Jammu & Kashmir',
    region: 'South Asia',
    category: 'Ceremonial',
    culture: 'Kashmiri Eid & Spring Blossom Tradition',
    costume: 'Embroidered Pheran, Kasaba Headgear & Silver Jewellery',
    costumeDetails:
        'Long flowing Kashmiri velvet pherans richly embroidered in golden tilla work, paired with traditional kasaba headpieces and silver pendants.',
    music: 'Kashmiri Choral Poetry & Tumbaknari',
    instruments: ['Kashmiri Chorus', 'Tumbaknari', 'Rabab', 'Santoor'],
    origin: 'Jammu & Kashmir, India',
    geoLocation: 'Northern India · Srinagar & Kashmir Valley (34.0837° N, 74.7973° E)',
    shortDescription: 'Graceful synchronized row dance celebrating spring blossoms & Eid in Kashmir.',
    level: 'Beginner',
    duration: '13 min',
    bpm: 94,
    rating: '4.8',
    artworkKey: 'wave',
    story:
        'Performed by women standing in two facing rows with linked arms, Rouf welcomes spring almond blossoms, Eid, and joyous weddings in Kashmir.',
    history:
        'Cherished for centuries in the Kashmir Valley, its poetic folk couplets ("Chhakri" & "Rouf") celebrate nature, friendship, and hospitality.',
    culturalSignificance:
        'Embodies Kashmiri serenity and collective grace, bringing families together on festive courtyards.',
    performanceStyle:
        'Two facing lines link arms across shoulders, gliding forward and backward in gentle synchronized hops ("footwork of the breeze").',
    interestingFacts: [
      'Dancers link arms in two facing lines rather than a circle.',
      'Melodic Kashmiri couplets are sung live by the dancers themselves.',
    ],
    musicNote: 'Lyrical Kashmiri call-and-response chorus with soft tumbaknari beats.',
    gradientColors: [Color(0xFF312E81), Color(0xFF5B21B6), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Linked Row Alignment', description: 'Link arms gently behind shoulders in a straight line.'),
      DanceStep(title: 'Breeze Forward Glide', description: 'Take two soft hopping steps forward on beat 1.'),
      DanceStep(title: 'Swaying Echo Step', description: 'Step back cleanly in unison as the second row answers.'),
    ],
    videos: [
      DanceVideo(
        title: 'Traditional Kashmiri Rouf Folk Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '03:45',
        durationSeconds: 225,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=kashmiri+rouf+folk+dance+performance',
      ),
      DanceVideo(
        title: 'Rouf Footwork & Row Sync Tutorial',
        channel: 'YouTube · Guided Practice',
        duration: '04:20',
        durationSeconds: 260,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=rouf+dance+steps+tutorial+kashmir',
      ),
    ],
    relatedDanceIds: ['thiruvathira', 'kummi', 'bonodori'],
  ),
  FolkDance(
    id: 'dollu_kunitha',
    name: 'Dollu Kunitha',
    country: 'India',
    state: 'Karnataka',
    region: 'South Asia',
    category: 'Devotional',
    culture: 'Karnataka Kuruba & Beereshwara Heritage',
    costume: 'Traditional White Dhoti, Black Sash & Decorated Dollu Drum',
    costumeDetails:
        'Crisp white dhotis cinched with black-and-gold waist sashes, colorful turbans, and heavy cylindrical dollu drums slung across the chest.',
    music: 'Dollu Drums, Taala Cymbals & Flute',
    instruments: ['Dollu Drum', 'Taala', 'Flute', 'Gong'],
    origin: 'Karnataka, India',
    geoLocation: 'Southern India · Bengaluru, Mysuru & North Karnataka (15.3173° N, 75.7139° E)',
    shortDescription: 'Thunderous Karnataka drum-dance uniting martial stamina & acrobatic formations.',
    level: 'Intermediate',
    duration: '18 min',
    bpm: 136,
    rating: '4.8',
    artworkKey: 'drum',
    story:
        'Named after the sacred "Dollu" percussion drum, this high-energy Karnataka folk art blends synchronized drumming with athletic leaps and pyramids.',
    history:
        'Preserved by the Kuruba Gowda community in honor of Lord Beereshwara, Dollu Kunitha echoes ancient folk legends through booming drum ensembles.',
    culturalSignificance:
        'A centerpiece of Mysuru Dasara processions and Karnataka state festivals, radiating discipline, strength, and shared rhythm.',
    performanceStyle:
        'Performers simultaneously beat heavy chest-slung drums while weaving fast circles, crouching spins, and multi-tier formations.',
    interestingFacts: [
      'A single traditional dollu drum can weigh over 10 kilograms during performance.',
      'Featured prominently at the world-famous Mysuru Dasara parade.',
    ],
    musicNote: 'Deep synchronized dollu bass rolls accented by brass taala cymbals.',
    gradientColors: [Color(0xFF22083D), Color(0xFF5B21B6), Color(0xFF9333EA)],
    steps: [
      DanceStep(title: 'Drum Stride Set', description: 'Balance stance evenly while cradling the drum weight.'),
      DanceStep(title: 'Double Stick Roll', description: 'Alternate strong right-hand stick beats with crisp left taps.'),
      DanceStep(title: 'Dasara Circle Leap', description: 'Spring into a half-turn on beat 4 without dropping tempo.'),
    ],
    videos: [
      DanceVideo(
        title: 'Mysuru Dasara Dollu Kunitha Performance',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:10',
        durationSeconds: 250,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=karnataka+dollu+kunitha+dasara+performance',
      ),
      DanceVideo(
        title: 'Dollu Kunitha Rhythm & Steps Practice',
        channel: 'YouTube · Guided Practice',
        duration: '05:00',
        durationSeconds: 300,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=dollu+kunitha+dance+steps+tutorial',
      ),
    ],
    relatedDanceIds: ['bhangra', 'karagattam', 'kpanlogo'],
  ),
  FolkDance(
    id: 'fugdi',
    name: 'Fugdi',
    country: 'India',
    state: 'Goa',
    region: 'South Asia',
    category: 'Festival',
    culture: 'Konkan Ganesh Chaturthi & Vrata Tradition',
    costume: 'Dotted Konkan Navvari Saree & Fresh Flower Garland',
    costumeDetails:
        'Traditional Konkan cotton or silk sarees worn in agile kachcha style with bright floral borders, silver anklets, and fresh marigold or jasmine hairpieces.',
    music: 'Fugdi Folk Verses & Ghumat Drum',
    instruments: ['Vocal Chorus', 'Ghumat', 'Hand Claps'],
    origin: 'Goa, India',
    geoLocation: 'Western Coast · Goa & Konkan Belt (15.2993° N, 74.1240° E)',
    shortDescription: 'Exuberant Konkan circle & partner spin dance celebrating Ganesh Chaturthi.',
    level: 'Beginner',
    duration: '14 min',
    bpm: 138,
    rating: '4.7',
    artworkKey: 'lotus',
    story:
        'Performed across Goa and the Konkan coast during Ganesh Chaturthi and Bhadrapada, Fugdi channels pure coastal joy into rapid whirling circles.',
    history:
        'Rooted in rural Konkan agrarian life, women gathered after daily chores to sing playful verses and spin together as a joyful stress reliever.',
    culturalSignificance:
        'Celebrates friendship, Konkani folk poetry, and festive energy across every Goan village during Ganeshotsav.',
    performanceStyle:
        'Starts slow with rhythmic "foog" exhaling breaths and accelerates into breathless pair-clasped spins and jumping circle formations.',
    interestingFacts: [
      'Dancers make a rhythmic "foog" breath sound that gave Fugdi its name.',
      'Variations include Zimma Fugdi, Kombda Fugdi, and Kalashi Fugdi (with water pots).',
    ],
    musicNote: 'Playful Konkani folk songs backed by crisp claps and ghumat percussion.',
    gradientColors: [Color(0xFF4C1D95), Color(0xFF7C3AED), Color(0xFFC084FC)],
    steps: [
      DanceStep(title: 'Konkan Circle Sway', description: 'Step lightly side-to-side chanting the opening verse.'),
      DanceStep(title: 'Crossed-Arm Spin', description: 'Clasp partner’s wrists and lean slightly back to spin smoothly.'),
      DanceStep(title: 'Foog Breath Finale', description: 'Accelerate into rhythmic hops ending with a joyful clap.'),
    ],
    videos: [
      DanceVideo(
        title: 'Goan Fugdi Traditional Festival Dance',
        channel: 'YouTube · Cultural Showcase',
        duration: '03:50',
        durationSeconds: 230,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=goa+fugdi+traditional+folk+dance+performance',
      ),
      DanceVideo(
        title: 'Fugdi Partner Spin & Steps Practice',
        channel: 'YouTube · Guided Practice',
        duration: '04:30',
        durationSeconds: 270,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=fugdi+dance+steps+tutorial+goa',
      ),
    ],
    relatedDanceIds: ['lavani', 'garba', 'kummi'],
  ),
  FolkDance(
    id: 'irish_dance',
    name: 'Irish Dance',
    country: 'Ireland',
    state: 'Dublin & Munster',
    region: 'Europe',
    category: 'Festival',
    culture: 'Celtic & Gaelic Heritage',
    costume: 'Embroidered Velvet Dress, Cape & Hard/Soft Ghillie Shoes',
    costumeDetails:
        'Solo stepdancers wear richly embroidered Celtic-knot dresses with pleated skirts and tiaras, paired with flexible leather ghillies (soft shoes) or fiberglass-tipped hard shoes for rhythmic trebles.',
    music: 'Fiddle, Bodhrán Drum, Tin Whistle & Uilleann Pipes',
    instruments: ['Fiddle', 'Bodhrán', 'Tin Whistle', 'Uilleann Pipes', 'Accordion'],
    origin: 'Ireland',
    geoLocation: 'Western Europe · Dublin, Cork & Galway (53.3498° N, 6.2603° W)',
    shortDescription: 'Lightning-fast Celtic footwork with rigid upper posture and crisp hard-shoe rhythms.',
    level: 'Intermediate',
    duration: '22 min',
    bpm: 132,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'waves',
    kathakComparison:
        'Like North Indian Kathak tatkar with ghungroo bells, Irish hard-shoe stepdance treats the floor as a drum—layering crisp treble rhythms over steady 4/4 reels and 6/8 jigs.',
    story:
        'From 18th-century Hedge Schools and village crossroads to global Riverdance stages, Irish Dance channels Gaelic music into dazzling, razor-sharp footwork.',
    history:
        'Preserved by traveling Irish Dance Masters in the 1700s, stepdancing evolved alongside social Céilí group dances and gained worldwide fame through Riverdance in 1994.',
    culturalSignificance:
        'A proud emblem of Irish identity across the Emerald Isle and the global diaspora, celebrating community Céilí gatherings and competitive Feis artistry.',
    performanceStyle:
        'Arms stay poised at the sides while legs execute rapid hop-2-3s, high leaps, crossovers, and resonant heel-toe clicks.',
    interestingFacts: [
      'Traditional Irish dancers keep their upper body still so all visual focus lands on intricate footwork.',
      'Riverdance debuted as a 7-minute interval act at Eurovision 1994 in Dublin.',
      'Hard shoes use fiberglass tips and heels to project crisp rhythms over acoustic fiddles.',
    ],
    musicNote: 'Driven by brisk 4/4 Reels, 6/8 Jigs, and syncopated Hornpipes.',
    gradientColors: [Color(0xFF1E1B4B), Color(0xFF4C1D95), Color(0xFF7C3AED)],
    steps: [
      DanceStep(title: 'Turned-Out Poise', description: 'Stand tall with shoulders relaxed and arms anchored cleanly.'),
      DanceStep(title: 'Hop-2-3 Soft Shoe', description: 'Spring off the toes with crossed ankles in light rhythm.'),
      DanceStep(title: 'Treble & Stamp', description: 'Brush ball of foot forward and back, then strike crisp heel.'),
    ],
    videos: [
      DanceVideo(
        title: 'Riverdance Original Eurovision Performance',
        channel: 'YouTube · Riverdance Official',
        duration: '07:05',
        durationSeconds: 425,
        type: 'Performance',
        youtubeVideoId: 'wOMgNwvVXio',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=riverdance+eurovision+1994+official',
      ),
      DanceVideo(
        title: 'Irish Stepdance Basics & Treble Tutorial',
        channel: 'YouTube · Guided Practice',
        duration: '06:20',
        durationSeconds: 380,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=irish+step+dance+beginner+tutorial+treble',
      ),
    ],
    relatedDanceIds: ['ceilidh', 'flamenco', 'hopak'],
  ),
  FolkDance(
    id: 'hula',
    name: 'Hula',
    country: 'USA (Hawaii)',
    state: 'Oʻahu & Hawaiʻi Island',
    region: 'Oceania',
    category: 'Devotional',
    culture: 'Native Hawaiian Polynesian',
    costume: 'Kapa Barkcloth, Paʻu Skirt & Fresh Maile/Plumeria Leis',
    costumeDetails:
        'Hula Kahiko dancers wear traditional kapa-inspired paʻu skirts, fresh fern and maile leis, and kupeʻe ankle/wrist adornments; Hula ʻAuana features flowing floral holokū gowns.',
    music: 'Ipu Heke Gourd, Pahu Sharkskin Drum, ʻUkulele & Mele Chant',
    instruments: ['Ipu Heke Gourd', 'Pahu Drum', 'ʻUlīʻulī Feathered Gourds', 'Pūʻili Bamboo', 'ʻUkulele'],
    origin: 'Hawaiian Islands, Polynesia',
    geoLocation: 'Central Pacific · Honolulu & Hilo, Hawaiʻi (19.8968° N, 155.5828° W)',
    shortDescription: 'Sacred Hawaiian storytelling dance where graceful hands paint ocean waves, winds, and legends.',
    level: 'Beginner',
    duration: '18 min',
    bpm: 96,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'waves',
    kathakComparison:
        'Much like Kathak’s hastas and abhinaya storytelling, Hula uses codified hand gestures (lima) to embody rain, blossoms, volcanoes, and ancestral poetry.',
    story:
        'In Hawaiian culture, Hula is living history—an oral archive passed down through Kumu Hula masters before written language existed.',
    history:
        'Rooted in ancient Polynesian temple chants (Hula Kahiko), Hula survived 19th-century bans under King Kalākaua’s cultural renaissance and thrives today at the Merrie Monarch Festival.',
    culturalSignificance:
        'Embodies Aloha, genealogy, and deep reverence for land (ʻāina), ocean, and goddesses Laka and Pele.',
    performanceStyle:
        'Soft bent knees keep hips swaying smoothly in kāholo and hela steps while wrists and eyes narrate every poetic verse.',
    interestingFacts: [
      'Hula Kahiko uses only chant and gourd/drum percussion; Hula ʻAuana adds melodic ʻukulele and slack-key guitar.',
      'The annual Merrie Monarch Festival in Hilo is the Olympics of traditional Hula.',
      'Every fresh lei is gathered with gratitude and never discarded casually after a dance.',
    ],
    musicNote: 'Anchored by steady Ipu Heke gourd pulses and harmonic mele vocal chants.',
    gradientColors: [Color(0xFF4C1D95), Color(0xFF6D28D9), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Kāholo Side Glide', description: 'Keep knees softly bent and glide four counts left, then right.'),
      DanceStep(title: 'Hela Toe Touch', description: 'Extend one foot diagonally forward while hips sway smoothly.'),
      DanceStep(title: 'Lima Ocean Story', description: 'Sweep palms in gentle waves mirroring the chant’s imagery.'),
    ],
    videos: [
      DanceVideo(
        title: 'Merrie Monarch Hula Kahiko Traditional Showcase',
        channel: 'YouTube · Cultural Archive',
        duration: '05:40',
        durationSeconds: 340,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=merrie+monarch+hula+kahiko+traditional+performance',
      ),
      DanceVideo(
        title: 'Hula Basic Steps: Kāholo, Hela & Hand Motions',
        channel: 'YouTube · Guided Practice',
        duration: '06:15',
        durationSeconds: 375,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=hula+basic+steps+kaholo+hela+tutorial',
      ),
    ],
    relatedDanceIds: ['haka', 'bonodori', 'kummi'],
  ),
  FolkDance(
    id: 'tango',
    name: 'Argentine Tango',
    country: 'Argentina',
    state: 'Buenos Aires',
    region: 'South America',
    category: 'Social',
    culture: 'Río de la Plata Urban Heritage',
    costume: 'Tailored Pinstripe Suit, Fedora & Slit Silk Cocktail Dress',
    costumeDetails:
        'Leaders wear sharp dark suits or vests with polished leather tango shoes; followers wear fluid slit dresses that showcase crisp leg sweeps (boleos) and high-heeled ankle-strap shoes.',
    music: 'Bandoneón Accordion, Violin, Piano & Double Bass',
    instruments: ['Bandoneón', 'Violin', 'Grand Piano', 'Double Bass', 'Acoustic Guitar'],
    origin: 'Buenos Aires & Montevideo (Río de la Plata)',
    geoLocation: 'South America · La Boca & San Telmo, Buenos Aires (34.6037° S, 58.3816° W)',
    shortDescription: 'Intimate, improvisational partner embrace driven by melancholic bandoneón melodies.',
    level: 'Intermediate',
    duration: '24 min',
    bpm: 116,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'duo',
    kathakComparison:
        'Both Tango’s improvised dialogue and Kathak’s live jugalbandi rely on split-second rhythmic listening—punctuating flowing phrases with sudden dramatic pauses (cortes vs tihais).',
    story:
        'Born in late-19th-century working-class port neighborhoods of Buenos Aires, Tango blended African candombe rhythms, Argentine milonga, and European immigrant melodies.',
    history:
        'Evolving from dockside dance halls to Paris salons and Buenos Aires Golden Age milongas, Tango was inscribed by UNESCO as Intangible Cultural Heritage in 2009.',
    culturalSignificance:
        'More than choreography, Tango is a silent conversation of breath, weight transfer, and trust shared in social milonga halls worldwide.',
    performanceStyle:
        'Built on a grounded walking stride, close chest-to-chest embrace (abrazo), pivoting figure-eight ochos, and crisp leg hooks (ganchos).',
    interestingFacts: [
      'UNESCO inscribed Argentine and Uruguayan Tango as Intangible Cultural Heritage in 2009.',
      'Social dancers invite partners with a subtle nod and eye contact called the "cabeceo".',
      'The signature bandoneón accordion was originally invented in Germany for church music.',
    ],
    musicNote: 'Syncopated 2/4 and 4/4 milonga and tango phrasing led by the weeping bandoneón.',
    gradientColors: [Color(0xFF2E1065), Color(0xFF5B21B6), Color(0xFF8B5CF6)],
    steps: [
      DanceStep(title: 'El Abrazo Embrace', description: 'Connect chest-to-chest with relaxed shoulders and shared axis.'),
      DanceStep(title: 'Tango Walk (Caminata)', description: 'Project each step cleanly from the core with smooth heel-to-toe roll.'),
      DanceStep(title: 'Ocho Pivot', description: 'Dissociate ribcage from hips to trace figure-eight arcs on the floor.'),
    ],
    videos: [
      DanceVideo(
        title: 'Argentine Tango UNESCO Cultural Heritage',
        channel: 'YouTube · UNESCO Archive',
        duration: '04:45',
        durationSeconds: 285,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=argentine+tango+unesco+intangible+cultural+heritage',
      ),
      DanceVideo(
        title: 'Argentine Tango Basic Walk & Ochos Practice',
        channel: 'YouTube · Guided Practice',
        duration: '07:10',
        durationSeconds: 430,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=argentine+tango+basic+walk+ochos+tutorial',
      ),
    ],
    relatedDanceIds: ['flamenco', 'samba', 'folklorico'],
  ),
  FolkDance(
    id: 'dragon_dance',
    name: 'Dragon Dance (Wu Long)',
    country: 'China',
    state: 'Zhejiang & Nationwide',
    region: 'East Asia',
    category: 'Festival',
    culture: 'Han Dynasty Lunar Heritage',
    costume: 'Silk & Bamboo Serpentine Dragon with Gold Scales & Silk Tunics',
    costumeDetails:
        'A 9-to-15-section articulated dragon crafted from silk, bamboo, and glowing scales is carried on poles by performers in matching embroidered martial tunics and sashes.',
    music: 'Tanggu War Drums, Brass Gongs & Clash Cymbals',
    instruments: ['Tanggu Big Drum', 'Brass Gong (Luo)', 'Cymbals (Bo)', 'Suona Horn'],
    origin: 'Han Dynasty China (206 BCE–220 CE)',
    geoLocation: 'East Asia · Hangzhou, Beijing & Global Chinatowns (30.2741° N, 120.1551° E)',
    shortDescription: 'Synchronized multi-dancer serpent undulating after the Pearl of Wisdom to drum thunder.',
    level: 'Intermediate',
    duration: '20 min',
    bpm: 136,
    rating: '4.8',
    artworkKey: 'fan',
    story:
        'Chasing a glowing Pearl of Wisdom held high by a lead dancer, the Chinese Dragon soars, coils, and plunges in seamless waves of team coordination.',
    history:
        'First documented in Han Dynasty rain-prayer rituals, Wu Long became the crowning spectacle of Lunar New Year and Lantern Festival processions across China and the diaspora.',
    culturalSignificance:
        'In Chinese tradition, dragons symbolize wisdom, auspicious rain, imperial dignity, and community prosperity.',
    performanceStyle:
        'Requires split-second pole-lifting teamwork to create figure-eight weaves, spiral coils, and leaping "dragon over gate" formations.',
    interestingFacts: [
      'A traditional Dragon Dance team ranges from 9 to over 50 coordinated pole bearers.',
      'The glowing orb led ahead of the dragon represents the Pearl of Wisdom and good fortune.',
      'Night performances illuminate translucent dragons with internal LEDs or traditional lanterns.',
    ],
    musicNote: 'Propulsive tanggu drums and crashing bronze gongs cue every coil and leap.',
    gradientColors: [Color(0xFF4C1D95), Color(0xFF7C3AED), Color(0xFFF59E0B)],
    steps: [
      DanceStep(title: 'Pearl Pursuit Wave', description: 'Sweep pole in continuous figure-eight arcs following the head.'),
      DanceStep(title: 'Spiral Coil Formation', description: 'Tighten circle inward while keeping the dragon spine undulating.'),
      DanceStep(title: 'Dragon Gate Leap', description: 'Lift head section high as body sections weave cleanly beneath.'),
    ],
    videos: [
      DanceVideo(
        title: 'Traditional Chinese Dragon Dance Wu Long',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:30',
        durationSeconds: 270,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=traditional+chinese+dragon+dance+wu+long+performance',
      ),
      DanceVideo(
        title: 'Dragon Dance Technique & Wave Patterns',
        channel: 'YouTube · Guided Practice',
        duration: '05:45',
        durationSeconds: 345,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=chinese+dragon+dance+basics+tutorial+figure+8',
      ),
    ],
    relatedDanceIds: ['bonodori', 'chhau', 'dollu_kunitha'],
  ),
  FolkDance(
    id: 'hopak',
    name: 'Ukrainian Hopak',
    country: 'Ukraine',
    state: 'Poltava & Kyiv',
    region: 'Europe',
    category: 'Festival',
    culture: 'Zaporozhian Cossack Heritage',
    costume: 'Vyshyvanka Embroidered Shirt, Sharovary Trousers & Floral Vinok',
    costumeDetails:
        'Men wear billowing crimson or cobalt sharovary trousers, embroidered vyshyvanka shirts, and red leather boots; women wear floral-embroidered blouses, woven plakhta skirts, and ribboned vinok flower crowns.',
    music: 'Bandura, Sopilka Flute, Violin & Bubon Tambourine',
    instruments: ['Bandura', 'Violin', 'Sopilka Flute', 'Cymbaly', 'Bubon Drum'],
    origin: 'Zaporozhian Sich, Ukraine',
    geoLocation: 'Eastern Europe · Poltava, Kyiv & Dnipro River Basin (50.4501° N, 30.5234° E)',
    shortDescription: 'Explosive Ukrainian Cossack dance famous for soaring split leaps and rapid squat kicks.',
    level: 'Advanced',
    duration: '20 min',
    bpm: 148,
    rating: '4.9',
    isFeatured: true,
    artworkKey: 'shield',
    kathakComparison:
        'While Hopak leaps skyward with Cossack acrobatics, its dizzying rapid women’s spins (obertas) share the crisp head-spotting discipline of Kathak chakkars.',
    story:
        'Born as a victory celebration among 16th-century Zaporozhian Cossacks, Hopak bursts with athletic daring, humor, and triumphant Ukrainian spirit.',
    history:
        'Named from the exclamation "Hop!" ("Jump!"), Hopak evolved from improvised Cossack camp dances into symphonic stage spectacles led by Pavlo Virsky’s National Ensemble.',
    culturalSignificance:
        'Celebrated as Ukraine’s national dance, embodying resilience, freedom, and joyous community pride.',
    performanceStyle:
        'Alternates lyrical women’s ribboned circles and rapid obertas spins with men’s gravity-defying prysyadka squats and mid-air roznozhka split leaps.',
    interestingFacts: [
      'The word "Hopak" comes from the Ukrainian verb "hopaty" (to jump or stomp).',
      'Pavlo Virsky’s Ukrainian National Folk Dance Ensemble popularized Hopak on world stages.',
      'Traditional dancers wear vibrant red-ribboned floral vinok crowns symbolizing youth and spring.',
    ],
    musicNote: 'Accelerating 2/4 folk melodies propelled by bandura strings and lively fiddles.',
    gradientColors: [Color(0xFF3B0764), Color(0xFF6D28D9), Color(0xFFC084FC)],
    steps: [
      DanceStep(title: 'Bihunets Running Step', description: 'Spring lightly forward with alternating heel-toe rebounds.'),
      DanceStep(title: 'Prysyadka Squat Kick', description: 'Drop into a balanced deep squat and alternate crisp leg extensions.'),
      DanceStep(title: 'Obertas Ribbon Spin', description: 'Spot a fixed point cleanly while turning in flowing circle formations.'),
    ],
    videos: [
      DanceVideo(
        title: 'Virsky Ukrainian National Ensemble Hopak',
        channel: 'YouTube · Cultural Showcase',
        duration: '05:15',
        durationSeconds: 315,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=ukrainian+hopak+virsky+traditional+folk+dance',
      ),
      DanceVideo(
        title: 'Ukrainian Hopak Prysyadka & Footwork Practice',
        channel: 'YouTube · Guided Practice',
        duration: '06:00',
        durationSeconds: 360,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=ukrainian+hopak+prysyadka+tutorial',
      ),
    ],
    relatedDanceIds: ['bhangra', 'irish_dance', 'chhau'],
  ),
  FolkDance(
    id: 'haka',
    name: 'Māori Haka',
    country: 'New Zealand',
    state: 'North Island (Aotearoa)',
    region: 'Oceania',
    category: 'Festival',
    culture: 'Māori Polynesian Heritage',
    costume: 'Woven Piupiu Flax Skirt, Korowai Cloak & Pounamu Jade',
    costumeDetails:
        'Performers wear traditional woven piupiu flax skirts that rattle with movement, geometric tāniko headbands, and carved pounamu greenstone pendants.',
    music: 'Choral Waiata Chants, Stomping Feet & Body Percussion',
    instruments: ['Vocal Chant', 'Foot Stomps (Takahi)', 'Chest & Thigh Slaps', 'Kōauau Flute'],
    origin: 'Aotearoa (New Zealand)',
    geoLocation: 'South Pacific · Rotorua & North Island (38.1368° S, 176.2497° E)',
    shortDescription: 'Fierce yet deeply unifying Māori posture dance of ancestral pride, chant, and rhythm.',
    level: 'Beginner',
    duration: '15 min',
    bpm: 112,
    rating: '4.9',
    artworkKey: 'shield',
    story:
        'Rooted in Māori oral history, Haka summons ancestral strength to welcome honored guests, celebrate milestones, or unite warriors.',
    history:
        'Performed for centuries across marae meeting grounds, the famous "Ka Mate" haka was composed around 1820 by Ngāti Toa chief Te Rauparaha.',
    culturalSignificance:
        'A sacred expression of mana (spiritual power), unity, and respect—performed at weddings, graduations, memorials, and Te Matatini national festivals.',
    performanceStyle:
        'Combines grounded wide stances, synchronized chest and thigh slaps, shimmering wiri hand trembles, and expressive pūkana facial focus.',
    interestingFacts: [
      'The shimmering hand motion called "wiri" represents heat waves rising from the summer earth.',
      'Te Matatini is the premier biennial national Kapa Haka festival in Aotearoa.',
      'Haka is performed both for ceremonial welcome (pōwhiri) and joyful celebration.',
    ],
    musicNote: 'Driven entirely by thunderous unison chants, crisp hand slaps, and rhythmic foot stomps.',
    gradientColors: [Color(0xFF1E1B4B), Color(0xFF4C1D95), Color(0xFF6D28D9)],
    steps: [
      DanceStep(title: 'Grounded Stance', description: 'Plant feet wider than shoulders with knees bent and spine strong.'),
      DanceStep(title: 'Takahi Foot Stomp', description: 'Drive heel and flat foot firmly into the ground on the chant pulse.'),
      DanceStep(title: 'Wiri Hand Shimmer', description: 'Rotate wrists rapidly with outstretched fingers in unison.'),
    ],
    videos: [
      DanceVideo(
        title: 'Te Matatini Traditional Kapa Haka Showcase',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:20',
        durationSeconds: 260,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=te+matatini+kapa+haka+traditional+maori+haka',
      ),
      DanceVideo(
        title: 'Haka Posture, Takahi & Wiri Basics',
        channel: 'YouTube · Guided Practice',
        duration: '05:10',
        durationSeconds: 310,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=maori+haka+wiri+basics+cultural+tutorial',
      ),
    ],
    relatedDanceIds: ['hula', 'kpanlogo', 'dollu_kunitha'],
  ),
  FolkDance(
    id: 'dabke',
    name: 'Dabke',
    country: 'Lebanon',
    state: 'Mount Lebanon & Levant',
    region: 'Middle East',
    category: 'Social',
    culture: 'Levantine Mountain Heritage',
    costume: 'Embroidered Thobe, Vest, Shirwal Trousers & Keffiyeh Scarf',
    costumeDetails:
        'Dancers wear richly embroidered Levantine thobes or crisp vests over pleated shirwal trousers, accented by fringed sashes and the leader’s twirling handkerchief (mahrama).',
    music: 'Mijwiz Double Reed, Tablah Drum & Oud',
    instruments: ['Mijwiz Reed Pipe', 'Tablah Goblet Drum', 'Oud', 'Arghul'],
    origin: 'Lebanon & the Levant',
    geoLocation: 'Eastern Mediterranean · Mount Lebanon, Baalbek & Beirut (33.8938° N, 35.5018° E)',
    shortDescription: 'Joyous Levantine shoulder-linked line dance powered by synchronized earth-shaking stomps.',
    level: 'Beginner',
    duration: '17 min',
    bpm: 126,
    rating: '4.8',
    artworkKey: 'duo',
    story:
        'Born when mountain villagers linked arms to stomp mud roofs compact before winter rains, Dabke turns collective labor into wedding celebration.',
    history:
        'Practiced across Lebanon, Palestine, Jordan, and Syria for generations, Dabke was inscribed on UNESCO’s Intangible Cultural Heritage list in 2023.',
    culturalSignificance:
        'Symbolizes solidarity, hospitality, and unbroken community joy—no Levantine wedding or harvest festival is complete without a Dabke line.',
    performanceStyle:
        'Dancers link hands or shoulders in a curving crescent led by the agile lawweeh, alternating crisp 6-count cross-steps with unified earth-shaking stomps.',
    interestingFacts: [
      'The Arabic word "dabke" literally means "stomping of the feet".',
      'Tradition holds that Dabke began on flat village rooftops to pack down mud and straw.',
      'The line leader (lawweeh) improvises high leaps while twirling a white handkerchief.',
    ],
    musicNote: 'Propulsive mijwiz double-reed melodies locked to crisp tablah drum grooves.',
    gradientColors: [Color(0xFF4C1D95), Color(0xFF7C3AED), Color(0xFFA78BFA)],
    steps: [
      DanceStep(title: 'Shoulder Link', description: 'Join hands or shoulders in a cohesive curving line.'),
      DanceStep(title: 'Six-Count Side Travel', description: 'Step left, cross right behind, step left, and hop lightly.'),
      DanceStep(title: 'Unified Stomp Accent', description: 'Drive the heel down together on beat six to shake the floor.'),
    ],
    videos: [
      DanceVideo(
        title: 'Baalbek Traditional Lebanese Dabke Ensemble',
        channel: 'YouTube · Cultural Showcase',
        duration: '04:05',
        durationSeconds: 245,
        type: 'Performance',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=lebanese+dabke+baalbek+traditional+folk+dance',
      ),
      DanceVideo(
        title: 'Dabke 6-Count Basic Steps & Stomp Tutorial',
        channel: 'YouTube · Guided Practice',
        duration: '05:30',
        durationSeconds: 330,
        type: 'Practice',
        youtubeSearchUrl: 'https://www.youtube.com/results?search_query=dabke+dance+basic+steps+tutorial',
      ),
    ],
    relatedDanceIds: ['ceilidh', 'bhangra', 'garba'],
  ),
];
