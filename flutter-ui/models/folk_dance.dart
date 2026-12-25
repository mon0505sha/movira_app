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
];
