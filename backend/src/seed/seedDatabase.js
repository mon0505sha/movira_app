require('dotenv').config();
const fs = require('fs');
const path = require('path');
const { connectDB, disconnectDB } = require('../config/db');
const FolkDance = require('../models/FolkDance');
const Video = require('../models/Video');
const Tutorial = require('../models/Tutorial');
const QuizQuestion = require('../models/QuizQuestion');

const COUNTRY_FLAGS = {
  India: '🇮🇳',
  Spain: '🇪🇸',
  Ireland: '🇮🇪',
  'USA (Hawaii)': '🇺🇸',
  Argentina: '🇦🇷',
  Brazil: '🇧🇷',
  China: '🇨🇳',
  Ukraine: '🇺🇦',
  'New Zealand': '🇳🇿',
  Lebanon: '🇱🇧',
  Ghana: '🇬🇭',
  Japan: '🇯🇵',
  Mexico: '🇲🇽',
  Scotland: '🏴󠁧󠁢󠁳󠁣󠁴󠁿',
};

const SEED_DANCES = [
  {
    slug: 'garba',
    name: 'Garba',
    country: 'India',
    state: 'Gujarat',
    region: 'South Asia',
    category: 'Devotional',
    culture: 'Gujarati Navratri',
    costume: 'Mirrored Chaniya Choli, Kediyu & Embroidered Dupatta',
    costumeDetails: 'Women wear flared mirrored Chaniya Cholis paired with embroidered dupattas and oxidized silver jewelry.',
    music: 'Dhol, Dholak, Manjira & Claps',
    instruments: ['Dhol', 'Dholak', 'Manjira', 'Tabla', 'Harmonium'],
    origin: 'Gujarat, India',
    geoLocation: 'Western India · Saurashtra, Ahmedabad & Vadodara (22.2587° N, 71.1924° E)',
    shortDescription: 'Joyful Navratri circle dance with rhythmic claps around a glowing lamp.',
    level: 'Beginner',
    duration: '18 min',
    bpm: 128,
    rating: 4.9,
    isFeatured: true,
    artworkKey: 'lotus',
    story: 'A radiant circle dance performed around a sacred lamp during Navratri, symbolizing cosmic rhythm and joyful unity.',
    history: 'Named after the Sanskrit word "garbha deep" (lamp inside a perforated clay pot), Garba evolved in Gujarat across nine sacred nights.',
    culturalSignificance: 'UNESCO recognized Garba of Gujarat on the Intangible Cultural Heritage list in 2023.',
    performanceStyle: 'Counter-clockwise concentric circles synchronized to accelerating 6-beat and 8-beat clap patterns.',
    interestingFacts: ['UNESCO inscribed Garba of Gujarat as Intangible Cultural Heritage in 2023.'],
    musicNote: 'Anchored by 6-beat and 8-beat dhol grooves with bright manjira accents.',
    steps: [
      { title: 'Taali Circle Step', description: 'Step left-right in a counter-clockwise arc with three crisp claps.' },
      { title: 'Dodhiyu Pivot', description: 'Sweep arms overhead and pivot smoothly on the ball of the foot.' },
      { title: 'Tran Taali Finale', description: 'Accelerate into rapid three-clap turns around the central lamp.' },
    ],
    videos: [
      { title: 'Navratri Garba Cultural Showcase', category: 'Performance', channel: 'UNESCO ICH Archive', duration: '04:20', durationSeconds: 260, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=navratri+garba+traditional+unesco' },
      { title: 'Garba 3-Clap & Dodhiyu Tutorial', category: 'Tutorial', channel: 'CCRT India · Folk Heritage', duration: '05:45', durationSeconds: 345, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=garba+basic+steps+tutorial' },
    ],
  },
  {
    slug: 'bhangra',
    name: 'Bhangra',
    country: 'India',
    state: 'Punjab',
    region: 'South Asia',
    category: 'Harvest',
    culture: 'Punjabi Vaisakhi',
    costume: 'Embroidered Kurta, Tehmat, Pagri Turban & Waistcoat',
    costumeDetails: 'Vibrant silk kurtas paired with pleated lungi/tehmat, embroidered waistcoat, and fan-crested turban.',
    music: 'Dhol, Algoza Flute & Chimta',
    instruments: ['Dhol', 'Algoza', 'Chimta', 'Tumbi', 'Dhad'],
    origin: 'Punjab, India',
    geoLocation: 'Northern India · Amritsar, Ludhiana & Jalandhar (31.1471° N, 75.3412° E)',
    shortDescription: 'High-energy Punjabi harvest celebration propelled by booming dhol beats.',
    level: 'Beginner',
    duration: '20 min',
    bpm: 140,
    rating: 4.9,
    isFeatured: true,
    artworkKey: 'dhol',
    story: 'Born in Punjab’s fertile fields during Vaisakhi, Bhangra channels gratitude and community joy into soaring leaps.',
    history: 'Originated as a seasonal harvest dance celebrated by Punjabi farmers across the five-river plains.',
    culturalSignificance: 'Global emblem of Punjabi vitality, hospitality, and celebratory resilience.',
    performanceStyle: 'High knee lifts, rhythmic shoulder bounces (modhe), and crisp palm-flicks synchronized to dhol chaal.',
    interestingFacts: ['Every major Bhangra move mimics agricultural motions like sowing and reaping.'],
    musicNote: 'Driven by the double-headed dhol barrel drum and twin algoza flutes.',
    steps: [
      { title: 'Dhol Chaal Bounce', description: 'Bounce shoulders cleanly to the 8-beat dhol pulse.' },
      { title: 'Dhamaal High Lift', description: 'Raise both arms high and hop lightly on alternating feet.' },
      { title: 'Jhumar Sway', description: 'Sweep arms in a relaxed harvest arc.' },
    ],
    videos: [
      { title: 'Punjab Vaisakhi Bhangra Performance', category: 'Performance', channel: 'CCRT India · Folk Heritage', duration: '04:30', durationSeconds: 270, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=traditional+punjabi+bhangra+performance' },
    ],
  },
  {
    slug: 'lavani',
    name: 'Lavani',
    country: 'India',
    state: 'Maharashtra',
    region: 'South Asia',
    category: 'Festival',
    culture: 'Marathi Folk Theatre',
    costume: 'Nine-Yard Nauvari Saree, Ghungroo Bells & Nath',
    costumeDetails: 'Traditional nine-yard Kashta/Nauvari silk saree paired with heavy brass ghungroo ankle bells and pearl nath nose ring.',
    music: 'Dholki Drum, Harmonium & Ghungroo',
    instruments: ['Dholki', 'Harmonium', 'Ghungroo', 'Manjira', 'Tabla'],
    origin: 'Maharashtra, India',
    geoLocation: 'Western India · Pune, Solapur & Kolhapur (18.5204° N, 73.8567° E)',
    shortDescription: 'Expressive Marathi rhythm combining swift dholki beats and dramatic storytelling.',
    level: 'Intermediate',
    duration: '22 min',
    bpm: 132,
    rating: 4.9,
    isFeatured: true,
    artworkKey: 'fan',
    story: 'Derived from "Lavanya" (beauty), Lavani blends soulful Marathi poetry with razor-sharp dholki footwork.',
    history: 'Flourished in 18th-century Maharashtra as an expressive folk art celebrating everyday life and heroism.',
    culturalSignificance: 'Cornerstone of Maharashtra’s Tamasha folk theatre and cultural festivals.',
    performanceStyle: 'Rapid ankle-bell footwork, expressive eye glances (ada), and graceful Nauvari saree pleats.',
    interestingFacts: ['Lavani performers wear up to 100 brass ghungroos on each ankle.'],
    musicNote: 'Anchored by crisp dholki syncopations and expressive vocal melody.',
    steps: [
      { title: 'Nauvari Stance & Ada', description: 'Hold dignified posture with expressive brow and wrist cues.' },
      { title: 'Dholki Heel Accent', description: 'Strike heel-flat patterns locked to the dholki cadence.' },
    ],
    videos: [
      { title: 'Traditional Maharashtra Lavani Showcase', category: 'Performance', channel: 'CCRT India · Folk Heritage', duration: '04:40', durationSeconds: 280, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=traditional+marathi+lavani+folk+dance' },
    ],
  },
  {
    slug: 'flamenco',
    name: 'Flamenco',
    country: 'Spain',
    state: 'Andalusia',
    region: 'Europe',
    category: 'Festival',
    culture: 'Andalusian Romani & Spanish',
    costume: 'Ruffled Bata de Cola Dress, Shawl & Hair Comb',
    costumeDetails: 'Sculpted flamenco dresses layered with ruffled flounces, fringed Manila shawls, and nail-studded taconeo shoes.',
    music: 'Acoustic Guitar, Palmas Claps & Cajón',
    instruments: ['Flamenco Guitar', 'Palmas Claps', 'Cajón', 'Castanets'],
    origin: 'Andalusia, Spain',
    geoLocation: 'Southern Spain · Seville, Córdoba & Granada (37.3891° N, 5.9845° W)',
    shortDescription: 'Passionate Spanish expression fusing poetic wrists and percussive heels.',
    level: 'Intermediate',
    duration: '24 min',
    bpm: 112,
    rating: 4.8,
    isFeatured: true,
    artworkKey: 'fan',
    kathakComparison: 'Historians trace Flamenco’s Romani roots back to northern India: both Flamenco zapateado and Kathak tatkar turn the dancer’s feet into a percussive instrument.',
    story: 'Born at Andalusian cultural crossroads, Flamenco fuses noble posture, expressive wrist spirals, and percussive footwork.',
    history: 'Shaped in southern Spain by Gitano (Romani), Moorish, Sephardic, and Andalusian communities.',
    culturalSignificance: 'Designated UNESCO Intangible Cultural Heritage in 2010.',
    performanceStyle: 'Combines sculpted arm arcs (braceo), spiraling wrists (floreo), and percussive heel strikes (zapateado).',
    interestingFacts: ['UNESCO added Flamenco to the Intangible Cultural Heritage list in 2010.'],
    musicNote: 'Anchored by the 12-beat compás, acoustic guitar rasgueado, and crisp palmas.',
    steps: [
      { title: 'Floreo Wrist Spiral', description: 'Rotate wrists smoothly like unfolding petals.' },
      { title: 'Golpe Accent Step', description: 'Strike flat foot cleanly on beats 1 and 4.' },
    ],
    videos: [
      { title: 'Seville Tablao Flamenco Showcase', category: 'Performance', channel: 'UNESCO ICH Archive', duration: '04:10', durationSeconds: 250, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=seville+tablao+flamenco+traditional+performance' },
    ],
  },
  {
    slug: 'irish_dance',
    name: 'Irish Dance',
    country: 'Ireland',
    state: 'Dublin & Munster',
    region: 'Europe',
    category: 'Festival',
    culture: 'Celtic & Gaelic Heritage',
    costume: 'Embroidered Velvet Dress & Hard/Soft Ghillie Shoes',
    costumeDetails: 'Richly embroidered Celtic-knot dresses paired with leather ghillies or fiberglass-tipped hard shoes.',
    music: 'Fiddle, Bodhrán Drum & Tin Whistle',
    instruments: ['Fiddle', 'Bodhrán', 'Tin Whistle', 'Uilleann Pipes'],
    origin: 'Ireland',
    geoLocation: 'Western Europe · Dublin, Cork & Galway (53.3498° N, 6.2603° W)',
    shortDescription: 'Lightning-fast Celtic footwork with rigid upper posture and crisp hard-shoe rhythms.',
    level: 'Intermediate',
    duration: '22 min',
    bpm: 132,
    rating: 4.9,
    isFeatured: true,
    artworkKey: 'waves',
    kathakComparison: 'Like North Indian Kathak tatkar with ghungroo bells, Irish hard-shoe stepdance treats the floor as a drum.',
    story: 'From 18th-century Hedge Schools to global Riverdance stages, Irish Dance channels Gaelic music into dazzling footwork.',
    history: 'Preserved by traveling Irish Dance Masters in the 1700s and popularized globally by Riverdance in 1994.',
    culturalSignificance: 'A proud emblem of Irish identity celebrating Céilí gatherings and Feis artistry.',
    performanceStyle: 'Arms stay poised at the sides while legs execute rapid hop-2-3s and resonant heel-toe clicks.',
    interestingFacts: ['Riverdance debuted as a 7-minute interval act at Eurovision 1994 in Dublin.'],
    musicNote: 'Driven by brisk 4/4 Reels, 6/8 Jigs, and syncopated Hornpipes.',
    steps: [
      { title: 'Hop-2-3 Soft Shoe', description: 'Spring off the toes with crossed ankles in light rhythm.' },
      { title: 'Treble & Stamp', description: 'Brush ball of foot forward and back, then strike crisp heel.' },
    ],
    videos: [
      { title: 'Riverdance Original Eurovision Performance', category: 'Performance', channel: 'Riverdance Official', duration: '07:05', durationSeconds: 425, youtubeVideoId: 'wOMgNwvVXio', youtubeSearchUrl: 'https://www.youtube.com/results?search_query=riverdance+eurovision+1994+official' },
    ],
  },
  {
    slug: 'hula',
    name: 'Hula',
    country: 'USA (Hawaii)',
    state: 'Oʻahu & Hawaiʻi Island',
    region: 'Oceania',
    category: 'Devotional',
    culture: 'Native Hawaiian Polynesian',
    costume: 'Kapa Barkcloth, Paʻu Skirt & Fresh Maile Leis',
    costumeDetails: 'Hula Kahiko dancers wear kapa-inspired paʻu skirts, fresh fern and maile leis, and kupeʻe adornments.',
    music: 'Ipu Heke Gourd, Pahu Drum & ʻUkulele',
    instruments: ['Ipu Heke Gourd', 'Pahu Drum', 'ʻUlīʻulī Gourds', 'ʻUkulele'],
    origin: 'Hawaiian Islands, Polynesia',
    geoLocation: 'Central Pacific · Honolulu & Hilo, Hawaiʻi (19.8968° N, 155.5828° W)',
    shortDescription: 'Sacred Hawaiian storytelling dance where graceful hands paint ocean waves and legends.',
    level: 'Beginner',
    duration: '18 min',
    bpm: 96,
    rating: 4.9,
    isFeatured: true,
    artworkKey: 'waves',
    kathakComparison: 'Much like Kathak’s hastas and abhinaya storytelling, Hula uses codified hand gestures (lima) to embody nature and ancestral poetry.',
    story: 'In Hawaiian culture, Hula is living history—an oral archive passed down through Kumu Hula masters.',
    history: 'Rooted in ancient Polynesian temple chants (Hula Kahiko) and celebrated at the Merrie Monarch Festival.',
    culturalSignificance: 'Embodies Aloha, genealogy, and deep reverence for land (ʻāina) and ocean.',
    performanceStyle: 'Soft bent knees keep hips swaying smoothly while wrists and eyes narrate every poetic verse.',
    interestingFacts: ['The annual Merrie Monarch Festival in Hilo is the Olympics of traditional Hula.'],
    musicNote: 'Anchored by steady Ipu Heke gourd pulses and harmonic mele vocal chants.',
    steps: [
      { title: 'Kāholo Side Glide', description: 'Keep knees softly bent and glide four counts left, then right.' },
      { title: 'Lima Ocean Story', description: 'Sweep palms in gentle waves mirroring the chant’s imagery.' },
    ],
    videos: [
      { title: 'Merrie Monarch Hula Kahiko Showcase', category: 'Performance', channel: 'Merrie Monarch Archive', duration: '05:40', durationSeconds: 340, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=merrie+monarch+hula+kahiko+traditional+performance' },
    ],
  },
  {
    slug: 'tango',
    name: 'Argentine Tango',
    country: 'Argentina',
    state: 'Buenos Aires',
    region: 'South America',
    category: 'Social',
    culture: 'Río de la Plata Urban Heritage',
    costume: 'Tailored Pinstripe Suit, Fedora & Slit Silk Dress',
    costumeDetails: 'Leaders wear dark tailored suits; followers wear fluid slit dresses showcasing leg sweeps and ankle-strap heels.',
    music: 'Bandoneón Accordion, Violin, Piano & Double Bass',
    instruments: ['Bandoneón', 'Violin', 'Grand Piano', 'Double Bass'],
    origin: 'Buenos Aires & Montevideo',
    geoLocation: 'South America · La Boca & San Telmo, Buenos Aires (34.6037° S, 58.3816° W)',
    shortDescription: 'Intimate, improvisational partner embrace driven by melancholic bandoneón melodies.',
    level: 'Intermediate',
    duration: '24 min',
    bpm: 116,
    rating: 4.9,
    isFeatured: true,
    artworkKey: 'duo',
    kathakComparison: 'Both Tango’s improvised dialogue and Kathak’s live jugalbandi punctuate flowing phrases with dramatic pauses.',
    story: 'Born in late-19th-century port neighborhoods of Buenos Aires, Tango blended African, Argentine, and European roots.',
    history: 'Inscribed by UNESCO as Intangible Cultural Heritage in 2009.',
    culturalSignificance: 'A silent conversation of breath, weight transfer, and trust shared in milonga halls worldwide.',
    performanceStyle: 'Grounded walking stride, close embrace (abrazo), figure-eight ochos, and crisp leg hooks.',
    interestingFacts: ['UNESCO inscribed Argentine and Uruguayan Tango in 2009.'],
    musicNote: 'Syncopated 2/4 and 4/4 phrasing led by the weeping bandoneón.',
    steps: [
      { title: 'El Abrazo Embrace', description: 'Connect chest-to-chest with relaxed shoulders and shared axis.' },
      { title: 'Ocho Pivot', description: 'Dissociate ribcage from hips to trace figure-eight arcs.' },
    ],
    videos: [
      { title: 'Argentine Tango UNESCO Cultural Heritage', category: 'Performance', channel: 'UNESCO ICH Archive', duration: '04:45', durationSeconds: 285, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=argentine+tango+unesco+intangible+cultural+heritage' },
    ],
  },
  {
    slug: 'hopak',
    name: 'Ukrainian Hopak',
    country: 'Ukraine',
    state: 'Poltava & Kyiv',
    region: 'Europe',
    category: 'Festival',
    culture: 'Zaporozhian Cossack Heritage',
    costume: 'Vyshyvanka Shirt, Sharovary Trousers & Vinok Crown',
    costumeDetails: 'Billowing sharovary trousers and embroidered vyshyvanka shirts alongside woven plakhta skirts and floral vinok crowns.',
    music: 'Bandura, Sopilka Flute, Violin & Bubon',
    instruments: ['Bandura', 'Violin', 'Sopilka Flute', 'Cymbaly', 'Bubon'],
    origin: 'Zaporozhian Sich, Ukraine',
    geoLocation: 'Eastern Europe · Poltava, Kyiv & Dnipro Basin (50.4501° N, 30.5234° E)',
    shortDescription: 'Explosive Ukrainian Cossack dance famous for soaring split leaps and rapid squat kicks.',
    level: 'Advanced',
    duration: '20 min',
    bpm: 148,
    rating: 4.9,
    isFeatured: true,
    artworkKey: 'shield',
    kathakComparison: 'Rapid women’s ribbon spins (obertas) share the crisp head-spotting discipline of Kathak chakkars.',
    story: 'Born as a victory celebration among 16th-century Zaporozhian Cossacks, Hopak bursts with athletic daring.',
    history: 'Popularized on world symphonic stages by Pavlo Virsky’s Ukrainian National Folk Dance Ensemble.',
    culturalSignificance: 'Celebrated as Ukraine’s national dance embodying resilience and community pride.',
    performanceStyle: 'Alternates lyrical ribbon circles and rapid obertas spins with deep prysyadka squats and split leaps.',
    interestingFacts: ['Derived from the Ukrainian verb "hopaty" (to jump or stomp).'],
    musicNote: 'Accelerating 2/4 folk melodies propelled by bandura strings and fiddles.',
    steps: [
      { title: 'Prysyadka Squat Kick', description: 'Drop into a balanced deep squat and alternate crisp leg kicks.' },
      { title: 'Obertas Ribbon Spin', description: 'Spot a fixed point cleanly while turning in circle formations.' },
    ],
    videos: [
      { title: 'Virsky Ukrainian National Ensemble Hopak', category: 'Performance', channel: 'Virsky Archive', duration: '05:15', durationSeconds: 315, youtubeSearchUrl: 'https://www.youtube.com/results?search_query=ukrainian+hopak+virsky+traditional+folk+dance' },
    ],
  },
];

const SEED_QUIZZES = [
  {
    level: 'Beginner',
    topic: 'States & Countries',
    question: 'Which Indian state is the birthplace of Garba and Dandiya Raas?',
    options: ['Punjab', 'Gujarat', 'Rajasthan', 'Maharashtra'],
    correctIndex: 1,
    explanation: 'Garba and Dandiya Raas originate from Gujarat and are celebrated across nine sacred nights of Navratri.',
  },
  {
    level: 'Beginner',
    topic: 'Costumes',
    question: 'What traditional nine-yard saree is worn by Lavani performers in Maharashtra?',
    options: ['Pheran', 'Nauvari Saree', 'Chaniya Choli', 'Mekhela Chador'],
    correctIndex: 1,
    explanation: 'Lavani dancers drape the iconic nine-yard Nauvari (Kashta) saree, paired with heavy ghungroo ankle bells.',
  },
  {
    level: 'Beginner',
    topic: 'Instruments',
    question: 'Which double-headed barrel drum drives the high-energy harvest dance Bhangra?',
    options: ['Dhol', 'Bandoneón', 'Ipu Heke', 'Mijwiz'],
    correctIndex: 0,
    explanation: 'The booming Dhol sets the infectious 8-beat pulse for Punjab’s Bhangra during Vaisakhi.',
  },
  {
    level: 'Intermediate',
    topic: 'History',
    question: 'Which 1994 Eurovision interval act brought Irish stepdance to global fame?',
    options: ['Celtic Tiger', 'Riverdance', 'Highland Fling', 'Celtic Storm'],
    correctIndex: 1,
    explanation: 'Riverdance debuted at Eurovision 1994 in Dublin and sparked a worldwide renaissance in Irish dance.',
  },
  {
    level: 'Intermediate',
    topic: 'Instruments',
    question: 'Which accordion-family instrument gives Argentine Tango its melancholic voice?',
    options: ['Bandoneón', 'Harmonium', 'Uilleann Pipes', 'Sopilka'],
    correctIndex: 0,
    explanation: 'The Bandoneón leads Buenos Aires milongas and tango orchestras with expressive breathing phrases.',
  },
  {
    level: 'Advanced',
    topic: 'History',
    question: 'Which 16th-century warrior community originated the athletic Ukrainian Hopak?',
    options: ['Zaporozhian Cossacks', 'Andalusian Gitanos', 'Kuruba Shepherds', 'Han Dynasty Scholars'],
    correctIndex: 0,
    explanation: 'Hopak began as a celebratory victory dance among Zaporozhian Cossacks along the Dnipro River.',
  },
  {
    level: 'Advanced',
    topic: 'History',
    question: 'Which Indian classical tradition shares Romani rhythmic roots with Spanish Flamenco?',
    options: ['Kathak', 'Manipuri', 'Sattriya', 'Odissi'],
    correctIndex: 0,
    explanation: 'Historians connect North Indian Kathak’s percussive footwork (tatkar) and spins (chakkars) with Flamenco zapateado and giros.',
  },
];

async function seedDatabase({ closeAfter = true } = {}) {
  const uri = process.env.MONGODB_URI || 'mongodb://127.0.0.1:27017/movira_prod';
  await connectDB(uri);

  const danceDocs = [];
  for (const item of SEED_DANCES) {
    const { videos, ...danceFields } = item;
    danceFields.countryFlag = COUNTRY_FLAGS[danceFields.country] || '🌍';
    const doc = await FolkDance.findOneAndUpdate(
      { slug: danceFields.slug },
      { $set: danceFields },
      { upsert: true, new: true }
    );
    danceDocs.push({ doc, videos });
  }

  for (const { doc, videos } of danceDocs) {
    let firstVideoId;
    for (const v of videos) {
      const vid = await Video.findOneAndUpdate(
        { dance: doc._id, title: v.title },
        {
          $set: {
            dance: doc._id,
            title: v.title,
            category: v.category,
            channel: v.channel,
            duration: v.duration,
            durationSeconds: v.durationSeconds,
            youtubeVideoId: v.youtubeVideoId,
            youtubeSearchUrl: v.youtubeSearchUrl,
            subtitles: doc.steps.map((s) => `${s.title}: ${s.description}`),
          },
        },
        { upsert: true, new: true }
      );
      if (!firstVideoId) firstVideoId = vid._id;
    }

    for (let i = 0; i < doc.steps.length; i++) {
      const st = doc.steps[i];
      await Tutorial.findOneAndUpdate(
        { dance: doc._id, stepIndex: i },
        {
          $set: {
            dance: doc._id,
            level: doc.level,
            stepIndex: i,
            title: st.title,
            description: st.description,
            practiceInstruction: `Count 1–8 steadily at ${doc.bpm} BPM with ${doc.music}. Repeat "${st.title}" 4 times focusing on posture & balance.`,
            bpm: doc.bpm,
            video: firstVideoId,
          },
        },
        { upsert: true, new: true }
      );
    }
  }

  for (const q of SEED_QUIZZES) {
    await QuizQuestion.findOneAndUpdate(
      { question: q.question },
      { $set: q },
      { upsert: true, new: true }
    );
  }

  console.log(
    `[MOVIRA SEED] Seeded ${danceDocs.length} dances, tutorials, videos & ${SEED_QUIZZES.length} quiz questions.`
  );
  if (closeAfter) await disconnectDB();
}

if (require.main === module) {
  seedDatabase().catch((err) => {
    console.error('[MOVIRA SEED] Error:', err);
    process.exit(1);
  });
}

module.exports = { seedDatabase, SEED_DANCES, SEED_QUIZZES };
