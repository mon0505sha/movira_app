export const QUIZ_QUESTIONS = [
  {
    id: 'q1',
    level: 'Beginner',
    question: 'Which Indian folk dance was inscribed by UNESCO as Intangible Cultural Heritage in 2023?',
    options: ['Garba', 'Bhangra', 'Lavani', 'Fugdi'],
    answer: 0,
    explanation: 'Garba of Gujarat was inscribed by UNESCO in December 2023 for its living community devotion during Navaratri.'
  },
  {
    id: 'q2',
    level: 'Beginner',
    question: 'Which dance is performed around a brass Nilavilakku lamp in Kerala?',
    options: ['Ghoomar', 'Thiruvathira', 'Bihu', 'Dabke'],
    answer: 1,
    explanation: 'Thiruvathira (Thiruvathirakali) is a serene Kerala circle dance performed around a lit brass oil lamp.'
  },
  {
    id: 'q3',
    level: 'Beginner',
    question: 'What is the traditional buffalo-horn wind instrument played during Assam’s Bihu dance?',
    options: ['Nadaswaram', 'Pepa', 'Bandoneón', 'Mijwiz'],
    answer: 1,
    explanation: 'The Pepa is carved from a water buffalo horn and gives Bihu its unmistakable spring melody.'
  },
  {
    id: 'q4',
    level: 'Intermediate',
    question: 'Which Tamil Nadu folk dance requires balancing a decorated pot on the head without touching it?',
    options: ['Kummi', 'Karagattam', 'Kolattam', 'Rouf'],
    answer: 1,
    explanation: 'Karagattam honors Goddess Mariamman with intricate footwork while balancing a floral Karagam pot.'
  },
  {
    id: 'q5',
    level: 'Intermediate',
    question: 'Which instrument defines the melancholic heartbeat of Argentine Tango?',
    options: ['Bandoneón', 'Cavaquinho', 'Chenda', 'Bodhrán'],
    answer: 0,
    explanation: 'The Bandoneón concertina became the signature musical voice of Buenos Aires Tango.'
  },
  {
    id: 'q6',
    level: 'Intermediate',
    question: 'Which Japanese festival dance takes place around a central yagura tower lit by paper lanterns?',
    options: ['Dragon Dance', 'Bon Odori', 'Hula', 'Ceilidh'],
    answer: 1,
    explanation: 'Bon Odori brings communities together in yukata around a yagura drum tower during Obon.'
  },
  {
    id: 'q7',
    level: 'Advanced',
    question: 'Which Chhau regional style is performed WITHOUT masks?',
    options: ['Purulia Chhau', 'Seraikella Chhau', 'Mayurbhanj Chhau', 'All Chhau styles'],
    answer: 2,
    explanation: 'Mayurbhanj Chhau of Odisha is performed unmasked, whereas Purulia and Seraikella use intricate masks.'
  },
  {
    id: 'q8',
    level: 'Advanced',
    question: 'What does the name "Dabke" literally mean in Levantine Arabic?',
    options: ['Circle of Stars', 'Stomping of the Feet', 'Harvest Wind', 'Joyful Leap'],
    answer: 1,
    explanation: 'Dabke means "stomping of the feet," rooted in villagers compacting mud roofs in unison.'
  }
];

export const INITIAL_COMMUNITY_POSTS = [
  {
    id: 'p1',
    author: 'Aarav Mehta',
    location: 'Ahmedabad, India',
    danceId: 'garba',
    title: 'Practiced 3-Clap Garba Turns for 20 Mins!',
    body: 'Using the 0.75x tempo guide really helped me keep my upper posture steady while spinning in a circle.',
    likes: 42,
    comments: ['Awesome rhythm!', 'Try Dandiya Raas next!']
  },
  {
    id: 'p2',
    author: 'Elena Morales',
    location: 'Seville, Spain',
    danceId: 'flamenco',
    title: 'Comparing Flamenco Floreo with Kathak Wrists',
    body: 'Both traditions use expressive wrist rotations to frame storytelling before sharp rhythmic footwork.',
    likes: 67,
    comments: ['Love this cultural bridge!']
  },
  {
    id: 'p3',
    author: 'Kwame Mensah',
    location: 'Accra, Ghana',
    danceId: 'kpanlogo',
    title: 'Gankogui Bell Timing Tips for Kpanlogo',
    body: 'Listen to the high-low bell pattern first—once your knees bounce with it, the torso ripples flow naturally.',
    likes: 35,
    comments: ['Super helpful tip!']
  }
];

export const ASSISTANT_FAQ = [
  {
    match: ['garba', 'gujarat', 'navaratri'],
    answer: 'Garba originates from Gujarat and is danced counter-clockwise around a lit earthen lamp (Garbha Deep) during Navaratri. It was inscribed by UNESCO in 2023. Key instruments: Dhol, Dholak, Manjira.'
  },
  {
    match: ['karagattam', 'tamil', 'pot'],
    answer: 'Karagattam is an ancient Tamil Nadu ritual dance honoring Goddess Mariamman. Performers balance a decorated brass or clay Karagam pot on their heads to Nadaswaram and Thavil music.'
  },
  {
    match: ['bhangra', 'punjab', 'dhol'],
    answer: 'Bhangra hails from Punjab and celebrates the Vaisakhi wheat harvest. Driven by thunderous Dhol beats, it features high-knee lifts, shoulder pops (modeh), and joyful boliyan verses.'
  },
  {
    match: ['flamenco', 'spain', 'andalusia'],
    answer: 'Flamenco from Andalusia, Spain blends soulful guitar, hand claps (palmas), and percussive zapateado footwork with expressive floreo wrist movements.'
  },
  {
    match: ['quiz', 'practice', 'learn', 'suggest'],
    answer: 'Try starting with Beginner dances like Garba, Bihu, Thiruvathira, or Bon Odori! Watch the embedded video in the Detail or Video Hub tab, then test yourself in the Quiz section.'
  }
];
