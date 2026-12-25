const express = require('express');
const { z } = require('zod');
const FolkDance = require('../models/FolkDance');
const QuizQuestion = require('../models/QuizQuestion');
const { validate } = require('../middleware/validate');

const router = express.Router();

const askSchema = z.object({
  query: z.string().trim().min(1).max(300),
});

router.post('/ask', validate(askSchema), async (req, res, next) => {
  try {
    const q = req.body.query.toLowerCase();

    if (q.includes('quiz') || q.includes('question')) {
      const questions = await QuizQuestion.find().limit(10);
      if (questions.length) {
        const pick = questions[Math.floor(Math.random() * questions.length)];
        return res.json({
          success: true,
          data: {
            source: `MOVIRA Verified Quiz Bank · ${pick.level}`,
            answer: `${pick.level} Quiz (${pick.topic}): ${pick.question}\nAnswer: ${pick.options[pick.correctIndex]} — ${pick.explanation}`,
            quizQuestion: pick,
          },
        });
      }
    }

    if (q.includes('suggest') || q.includes('beginner') || q.includes('intermediate') || q.includes('advanced')) {
      const level = q.includes('advanced')
        ? 'Advanced'
        : q.includes('intermediate')
          ? 'Intermediate'
          : 'Beginner';
      const picks = await FolkDance.find({ level }).limit(3).select('slug name country origin level bpm steps');
      if (picks.length) {
        return res.json({
          success: true,
          data: {
            source: 'MOVIRA Curriculum · Verified Reference',
            answer: `Learning Suggestion (${level}): Try ${picks.map((d) => `${d.name} (${d.country})`).join(', ')}.`,
            danceSlug: picks[0].slug,
          },
        });
      }
    }

    const dances = await FolkDance.find().select(
      'slug name country state origin story history culturalSignificance costumeDetails instruments musicNote kathakComparison interestingFacts'
    );
    const match = dances.find(
      (d) =>
        q.includes(d.name.toLowerCase()) ||
        q.includes(d.slug.replace(/_/g, ' ')) ||
        q.includes(d.country.toLowerCase()) ||
        q.includes(d.state.toLowerCase())
    );

    if (match) {
      let answer = `${match.name} (${match.origin}): ${match.story}`;
      if (q.includes('costume') || q.includes('dress')) {
        answer = `${match.name} Costume (${match.origin}): ${match.costumeDetails}`;
      } else if (q.includes('instrument') || q.includes('music')) {
        answer = `${match.name} Instruments: ${match.instruments.join(', ')}. ${match.musicNote}`;
      } else if (q.includes('history') || q.includes('origin')) {
        answer = `${match.name} History: ${match.history} Significance: ${match.culturalSignificance}`;
      }
      return res.json({
        success: true,
        data: {
          source: `MOVIRA Verified Cultural Archive · ${match.country}`,
          answer,
          danceSlug: match.slug,
        },
      });
    }

    return res.json({
      success: true,
      data: {
        source: 'MOVIRA Grounded Reference Guardrail',
        answer:
          'I only share verified cultural facts from MOVIRA’s database and will not invent details. Ask about Garba, Bhangra, Lavani, Bihu, Kalbelia, Theyyam, Flamenco, Irish Dance, Hula, Tango, Hopak, or request a quiz question.',
      },
    });
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
