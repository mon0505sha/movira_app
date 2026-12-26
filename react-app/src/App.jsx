import React, { useEffect, useMemo, useState } from 'react';
import {
  ArrowLeft, Award, Bell, Bookmark, CheckCircle2, Compass, Download,
  Eye, EyeOff, Globe, Grid, Heart, HelpCircle, Home, List, MessageCircle,
  Music, Play, Plus, Search, Share2, Sparkles, Trophy, User, Video, Volume2, VolumeX
} from 'lucide-react';
import { DANCES, ytThumb } from './data/dances';
import { ASSISTANT_FAQ, INITIAL_COMMUNITY_POSTS, QUIZ_QUESTIONS } from './data/extras';

function MoviraEmblem({ size = 48 }) {
  return (
    <svg width={size} height={size} viewBox="0 0 100 100" fill="none">
      <circle cx="50" cy="50" r="46" fill="url(#mg)" stroke="#E8B949" strokeWidth="3" />
      <circle cx="52" cy="27" r="7" fill="#FFFFFF" />
      <path d="M35 42C44 35 58 35 68 41C60 48 53 50 47 50C40 50 36 46 35 42Z" fill="#FFFFFF" />
      <path d="M48 50C62 52 70 61 65 73C56 76 44 74 37 64C42 60 45 55 48 50Z" fill="#E8B949" />
      <path d="M32 68C25 53 28 32 45 22" stroke="#E8B949" strokeWidth="3.5" strokeLinecap="round" />
      <defs>
        <linearGradient id="mg" x1="8" y1="8" x2="92" y2="92" gradientUnits="userSpaceOnUse">
          <stop stopColor="#22083D" />
          <stop offset="0.55" stopColor="#5B21B6" />
          <stop offset="1" stopColor="#8B5CF6" />
        </linearGradient>
      </defs>
    </svg>
  );
}

function EmbeddedVideo({ youtubeId, title, autoPlay = false, speed = 1 }) {
  const src = `https://www.youtube.com/embed/${youtubeId}?playsinline=1&rel=0&modestbranding=1${autoPlay ? '&autoplay=1' : ''}`;
  return (
    <div>
      <div className="video-frame-wrap">
        <iframe
          key={`${youtubeId}-${autoPlay}`}
          src={src}
          title={title || 'MOVIRA Folk Dance Video'}
          allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; fullscreen"
          allowFullScreen
        />
      </div>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginTop: 8, fontSize: 11.5, color: '#6C5A82' }}>
        <span>Streaming directly inside MOVIRA</span>
        <span style={{ fontWeight: 700, color: '#5B21B6' }}>Target Tempo: {speed}x</span>
      </div>
    </div>
  );
}

export default function App() {
  const [stage, setStage] = useState('splash'); // splash | onboarding | auth | app
  const [onboardIdx, setOnboardIdx] = useState(0);
  const [authMode, setAuthMode] = useState('login'); // login | signup | forgot | otp
  const [showPass, setShowPass] = useState(false);
  const [authForm, setAuthForm] = useState({ name: '', email: '', password: '', otp: '' });
  const [authErr, setAuthErr] = useState('');
  const [user, setUser] = useState({ name: 'Cultural Explorer', email: 'guest@movira.app', level: 'Intermediate', isGuest: true });

  const [tab, setTab] = useState('home'); // home | explore | saved | profile
  const [subScreen, setSubScreen] = useState(null); // null | detail | video | practice | quiz | assistant | community | offline | progress | notifications | indian | world
  const [selectedDance, setSelectedDance] = useState(DANCES[0]);
  const [activeVideoDance, setActiveVideoDance] = useState(DANCES[0]);

  const [viewMode, setViewMode] = useState('grid');
  const [regionFilter, setRegionFilter] = useState('All');
  const [searchQuery, setSearchQuery] = useState('');
  const [recentSearches, setRecentSearches] = useState(['Garba', 'Karagattam', 'Flamenco']);

  const [savedIds, setSavedIds] = useState(['garba', 'flamenco']);
  const [collections, setCollections] = useState([
    { id: 'c1', name: 'Indian Heritage Favorites', items: ['garba', 'karagattam', 'bhangra'] },
    { id: 'c2', name: 'World Stage Classics', items: ['flamenco', 'bonodori'] }
  ]);
  const [newColName, setNewColName] = useState('');
  const [offlineIds, setOfflineIds] = useState(['garba', 'thiruvathira']);
  const [completedTutorials, setCompletedTutorials] = useState(['garba']);

  // Video & Practice state
  const [playbackSpeed, setPlaybackSpeed] = useState(1.0);
  const [volume, setVolume] = useState(85);
  const [muted, setMuted] = useState(false);
  const [subtitlesOn, setSubtitlesOn] = useState(true);
  const [practiceStep, setPracticeStep] = useState(0);

  // Quiz state
  const [quizLevel, setQuizLevel] = useState('All');
  const [quizIdx, setQuizIdx] = useState(0);
  const [quizScore, setQuizScore] = useState(0);
  const [quizPicked, setQuizPicked] = useState(null);
  const [quizDone, setQuizDone] = useState(false);

  // AI Assistant
  const [chatInput, setChatInput] = useState('');
  const [messages, setMessages] = useState([
    { role: 'bot', text: 'Namaste! Ask me about any Indian or World folk dance, costumes, instruments, or history.' }
  ]);

  // Community & Notifications & Share
  const [posts, setPosts] = useState(INITIAL_COMMUNITY_POSTS);
  const [newPostText, setNewPostText] = useState('');
  const [notifications, setNotifications] = useState([
    { id: 'n1', title: 'Daily Practice Streak', body: 'Complete 1 step in Karagattam to keep your 5-day streak!', enabled: true },
    { id: 'n2', title: 'New World Dance Spotlight', body: 'Explore Ukrainian Hopak and Scottish Ceilidh videos.', enabled: true },
    { id: 'n3', title: 'Cultural Quiz Challenge', body: 'Test your knowledge on UNESCO-listed folk dances.', enabled: false }
  ]);
  const [shareItem, setShareItem] = useState(null);

  useEffect(() => {
    if (stage === 'splash') {
      const t = setTimeout(() => setStage('onboarding'), 1600);
      return () => clearTimeout(t);
    }
  }, [stage]);

  const filteredDances = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    return DANCES.filter((d) => {
      const regionOk =
        regionFilter === 'All' ||
        (regionFilter === 'India' && d.country === 'India') ||
        (regionFilter === 'World' && d.country !== 'India') ||
        d.level === regionFilter;
      if (!regionOk) return false;
      if (!q) return true;
      return [
        d.name, d.country, d.state, d.region, d.category,
        d.culture, d.costume, d.instruments.join(' ')
      ].some((f) => f.toLowerCase().includes(q));
    });
  }, [searchQuery, regionFilter]);

  const toggleSave = (id) => {
    setSavedIds((prev) => (prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id]));
  };

  const openDanceDetail = (dance) => {
    setSelectedDance(dance);
    setPracticeStep(0);
    setSubScreen('detail');
    if (searchQuery.trim() && !recentSearches.includes(searchQuery.trim())) {
      setRecentSearches((prev) => [searchQuery.trim(), ...prev].slice(0, 6));
    }
  };

  const handleAuthSubmit = (e) => {
    e.preventDefault();
    setAuthErr('');
    if (authMode === 'signup' && authForm.name.trim().length < 2) {
      setAuthErr('Please enter your full name.');
      return;
    }
    if (authMode !== 'otp' && !authForm.email.includes('@')) {
      setAuthErr('Please enter a valid email address.');
      return;
    }
    if ((authMode === 'login' || authMode === 'signup') && authForm.password.length < 6) {
      setAuthErr('Password must be at least 6 characters.');
      return;
    }
    if (authMode === 'forgot') {
      setAuthMode('otp');
      return;
    }
    setUser({
      name: authForm.name.trim() || authForm.email.split('@')[0],
      email: authForm.email || 'explorer@movira.app',
      level: 'Intermediate',
      isGuest: false
    });
    setStage('app');
  };

  const sendAssistant = (qText) => {
    const query = (qText ?? chatInput).trim();
    if (!query) return;
    const low = query.toLowerCase();
    const hit = ASSISTANT_FAQ.find((item) => item.match.some((k) => low.includes(k)));
    const danceHit = DANCES.find((d) => low.includes(d.name.toLowerCase()) || low.includes(d.state.toLowerCase()));
    const reply = hit
      ? hit.answer
      : danceHit
        ? `${danceHit.name} (${danceHit.state}, ${danceHit.country}): ${danceHit.history} Traditional instruments: ${danceHit.instruments.join(', ')}.`
        : 'Great question! MOVIRA covers 29 traditional folk dances across India and the world. Ask about any dance like Garba, Karagattam, Bhangra, Flamenco, Bon Odori, or Hopak.';
    setMessages((prev) => [...prev, { role: 'user', text: query }, { role: 'bot', text: reply }]);
    setChatInput('');
  };

  const filteredQuiz = useMemo(() => {
    if (quizLevel === 'All') return QUIZ_QUESTIONS;
    return QUIZ_QUESTIONS.filter((q) => q.level === quizLevel);
  }, [quizLevel]);

  if (stage === 'splash') {
    return (
      <div className="movira-shell gradient-hero" style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', padding: 32, textAlign: 'center' }}>
        <MoviraEmblem size={108} />
        <h1 style={{ fontSize: 34, fontWeight: 900, letterSpacing: 4, marginTop: 20 }}>MOVIRA</h1>
        <p style={{ color: '#FDE68A', fontSize: 13, fontWeight: 700, letterSpacing: 1.4, marginTop: 8 }}>
          DISCOVER • LEARN • EXPERIENCE CULTURE
        </p>
        <div style={{ marginTop: 28, fontSize: 12, opacity: 0.8 }}>Loading Cultural Heritage Studio...</div>
      </div>
    );
  }

  if (stage === 'onboarding') {
    const slides = [
      { title: 'Discover Folk Dances', desc: 'Explore 29+ authentic folk traditions from Indian states and continents worldwide.', badge: '29+ Traditions' },
      { title: 'Watch & Practice In-App', desc: 'Stream real folk dance performances directly inside MOVIRA with step-by-step tutorials.', badge: 'Direct Video' },
      { title: 'Quiz, Collect & Share', desc: 'Track your daily streak, earn cultural badges, and share heritage cards with friends.', badge: 'Learn Together' }
    ];
    const s = slides[onboardIdx];
    return (
      <div className="movira-shell" style={{ display: 'flex', flexDirection: 'column', justifyContent: 'space-between', padding: 24 }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          <MoviraEmblem size={42} />
          <button className="pill" onClick={() => setStage('auth')}>Skip</button>
        </div>
        <div className="gradient-hero" style={{ borderRadius: 28, padding: 28, textAlign: 'center' }}>
          <span className="pill gold">{s.badge}</span>
          <h2 style={{ fontSize: 24, fontWeight: 800, marginTop: 16 }}>{s.title}</h2>
          <p style={{ fontSize: 14, lineHeight: 1.6, opacity: 0.92, marginTop: 10 }}>{s.desc}</p>
        </div>
        <div>
          <div style={{ display: 'flex', justifyContent: 'center', gap: 8, marginBottom: 18 }}>
            {slides.map((_, i) => (
              <span key={i} style={{ width: i === onboardIdx ? 24 : 8, height: 8, borderRadius: 99, background: i === onboardIdx ? '#6D28D9' : '#E2D9F3', transition: '0.2s' }} />
            ))}
          </div>
          <button
            className="btn-primary"
            style={{ width: '100%' }}
            onClick={() => (onboardIdx < 2 ? setOnboardIdx(onboardIdx + 1) : setStage('auth'))}
          >
            {onboardIdx < 2 ? 'Next' : 'Get Started'}
          </button>
        </div>
      </div>
    );
  }

  if (stage === 'auth') {
    return (
      <div className="movira-shell" style={{ padding: 24, display: 'flex', flexDirection: 'column', justifyContent: 'center' }}>
        <div style={{ textAlign: 'center', marginBottom: 22 }}>
          <MoviraEmblem size={68} />
          <h2 style={{ fontSize: 24, fontWeight: 900, marginTop: 10, color: '#22083D' }}>Welcome to MOVIRA</h2>
          <p style={{ fontSize: 13, color: '#6C5A82' }}>Sign in to sync collections, progress, and quizzes</p>
        </div>

        <div style={{ display: 'flex', gap: 8, justifyContent: 'center', marginBottom: 16 }}>
          <button className={`pill ${authMode === 'login' ? 'active' : ''}`} onClick={() => setAuthMode('login')}>Login</button>
          <button className={`pill ${authMode === 'signup' ? 'active' : ''}`} onClick={() => setAuthMode('signup')}>Sign Up</button>
          <button className={`pill ${authMode === 'forgot' ? 'active' : ''}`} onClick={() => setAuthMode('forgot')}>Forgot</button>
        </div>

        <form onSubmit={handleAuthSubmit} style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
          {authMode === 'signup' && (
            <input className="input" placeholder="Full Name" value={authForm.name} onChange={(e) => setAuthForm({ ...authForm, name: e.target.value })} />
          )}
          {authMode !== 'otp' ? (
            <input className="input" type="email" placeholder="Email Address" value={authForm.email} onChange={(e) => setAuthForm({ ...authForm, email: e.target.value })} />
          ) : (
            <input className="input" placeholder="Enter 6-digit OTP (e.g. 123456)" value={authForm.otp} onChange={(e) => setAuthForm({ ...authForm, otp: e.target.value })} />
          )}
          {(authMode === 'login' || authMode === 'signup') && (
            <div style={{ position: 'relative' }}>
              <input className="input" type={showPass ? 'text' : 'password'} placeholder="Password (min 6 chars)" value={authForm.password} onChange={(e) => setAuthForm({ ...authForm, password: e.target.value })} />
              <button type="button" onClick={() => setShowPass(!showPass)} style={{ position: 'absolute', right: 12, top: 10, background: 'none', border: 'none', color: '#6C5A82', cursor: 'pointer' }}>
                {showPass ? <EyeOff size={18} /> : <Eye size={18} />}
              </button>
            </div>
          )}
          {authErr && <div style={{ color: '#B91C1C', background: '#FEE2E2', padding: '8px 12px', borderRadius: 10, fontSize: 12.5, fontWeight: 600 }}>{authErr}</div>}
          <button className="btn-primary" type="submit">
            {authMode === 'login' ? 'Sign In' : authMode === 'signup' ? 'Create Account' : authMode === 'forgot' ? 'Send OTP' : 'Verify OTP'}
          </button>
        </form>

        <button
          className="pill"
          style={{ width: '100%', justifyContent: 'center', marginTop: 12, padding: '11px 14px' }}
          onClick={() => {
            setUser({ name: 'Google Dancer', email: 'google.user@movira.app', level: 'Beginner', isGuest: false });
            setStage('app');
          }}
        >
          Continue with Google
        </button>
        <button
          onClick={() => setStage('app')}
          style={{ marginTop: 14, background: 'none', border: 'none', color: '#6D28D9', fontWeight: 700, fontSize: 13.5, cursor: 'pointer' }}
        >
          Explore as Guest →
        </button>
      </div>
    );
  }

  // Sub-screens inside main app
  const renderSubScreen = () => {
    if (subScreen === 'detail') {
      const d = selectedDance;
      const related = DANCES.filter((x) => d.relatedIds.includes(x.id));
      const isSaved = savedIds.includes(d.id);
      const isOffline = offlineIds.includes(d.id);
      return (
        <div style={{ paddingBottom: 96 }}>
          <div className="gradient-hero" style={{ padding: '14px 16px', display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
            <button onClick={() => setSubScreen(null)} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}>
              <ArrowLeft size={20} />
            </button>
            <span style={{ fontWeight: 800, fontSize: 16 }}>{d.flag} {d.name}</span>
            <div style={{ display: 'flex', gap: 8 }}>
              <button onClick={() => setShareItem(d)} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}>
                <Share2 size={18} />
              </button>
              <button onClick={() => toggleSave(d.id)} style={{ background: isSaved ? '#E8B949' : 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: isSaved ? '#22083D' : '#fff', cursor: 'pointer' }}>
                <Bookmark size={18} />
              </button>
            </div>
          </div>

          <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 14 }}>
            <div className="card">
              <img src={ytThumb(d.youtubeId)} alt={d.name} style={{ width: '100%', height: 210, objectFit: 'cover', display: 'block' }} />
              <div style={{ padding: 14 }}>
                <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap', marginBottom: 8 }}>
                  <span className="pill active">{d.level}</span>
                  <span className="pill">{d.state}, {d.country}</span>
                  <span className="pill gold">{d.bpm} BPM</span>
                </div>
                <p style={{ fontSize: 13.5, lineHeight: 1.5, color: '#4B3B63' }}>{d.shortDescription}</p>
              </div>
            </div>

            {/* Direct In-App Video Player */}
            <div className="card" style={{ padding: 14 }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 10 }}>
                <h3 style={{ fontSize: 15, fontWeight: 800 }}>Watch & Practice Inside MOVIRA</h3>
                <div style={{ display: 'flex', gap: 4 }}>
                  {[0.75, 1.0, 1.25].map((sp) => (
                    <button
                      key={sp}
                      onClick={() => setPlaybackSpeed(sp)}
                      style={{
                        padding: '4px 9px',
                        borderRadius: 8,
                        border: 'none',
                        fontSize: 11,
                        fontWeight: 800,
                        cursor: 'pointer',
                        background: playbackSpeed === sp ? '#E8B949' : '#3B0764',
                        color: playbackSpeed === sp ? '#22083D' : '#FFFFFF'
                      }}
                    >
                      {sp}x
                    </button>
                  ))}
                </div>
              </div>
              <EmbeddedVideo youtubeId={d.youtubeId} title={`${d.name} Performance`} speed={playbackSpeed} />
              <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginTop: 10 }}>
                <button onClick={() => setMuted(!muted)} style={{ background: '#F5F2FF', border: 'none', borderRadius: 10, padding: 7, color: '#5B21B6', cursor: 'pointer' }}>
                  {muted || volume === 0 ? <VolumeX size={16} /> : <Volume2 size={16} />}
                </button>
                <input type="range" min="0" max="100" value={muted ? 0 : volume} onChange={(e) => { setVolume(Number(e.target.value)); setMuted(false); }} style={{ flex: 1, accentColor: '#6D28D9' }} />
                <span style={{ fontSize: 11.5, fontWeight: 700, color: '#6C5A82' }}>{muted ? 0 : volume}%</span>
              </div>
              <div style={{ display: 'flex', gap: 8, marginTop: 12 }}>
                <button className="btn-gold" style={{ flex: 1 }} onClick={() => setSubScreen('practice')}>
                  <Play size={15} /> Practice Studio
                </button>
                <button className="pill" onClick={() => setOfflineIds((p) => (p.includes(d.id) ? p : [...p, d.id]))}>
                  <Download size={14} /> {isOffline ? 'Saved Offline' : 'Download'}
                </button>
              </div>
            </div>

            {/* Expandable Cultural Info */}
            {[
              { t: 'Origin & Geography', c: `${d.origin} (${d.region}) — ${d.culture}` },
              { t: 'History & Tradition', c: d.history },
              { t: 'Cultural Significance', c: d.culturalSignificance },
              { t: 'Traditional Costumes', c: d.costume },
              { t: 'Instruments & Music', c: d.instruments.join(' • ') },
              { t: 'Performance Style', c: d.performanceStyle }
            ].map((sec) => (
              <details key={sec.t} className="card" style={{ padding: '12px 14px' }} open={sec.t === 'Origin & Geography'}>
                <summary style={{ fontWeight: 800, fontSize: 14, cursor: 'pointer', color: '#22083D' }}>{sec.t}</summary>
                <p style={{ fontSize: 13, lineHeight: 1.55, color: '#4B3B63', marginTop: 8 }}>{sec.c}</p>
              </details>
            ))}

            <div className="card" style={{ padding: 14 }}>
              <h4 style={{ fontSize: 14, fontWeight: 800, marginBottom: 8 }}>Interesting Cultural Facts</h4>
              {d.facts.map((f, i) => (
                <p key={i} style={{ fontSize: 12.5, color: '#4B3B63', marginBottom: 5 }}>• {f}</p>
              ))}
            </div>

            {related.length > 0 && (
              <div>
                <h4 style={{ fontSize: 14.5, fontWeight: 800, marginBottom: 8 }}>Related Folk Dances</h4>
                <div className="grid-2">
                  {related.map((rd) => (
                    <div key={rd.id} className="card" style={{ cursor: 'pointer' }} onClick={() => openDanceDetail(rd)}>
                      <img src={ytThumb(rd.youtubeId)} alt={rd.name} style={{ width: '100%', height: 95, objectFit: 'cover' }} />
                      <div style={{ padding: 10 }}>
                        <div style={{ fontWeight: 800, fontSize: 13 }}>{rd.flag} {rd.name}</div>
                        <div style={{ fontSize: 11, color: '#6C5A82' }}>{rd.state}</div>
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            )}
          </div>
        </div>
      );
    }

    if (subScreen === 'video') {
      return (
        <div style={{ paddingBottom: 96 }}>
          <div className="gradient-hero" style={{ padding: '14px 16px', display: 'flex', alignItems: 'center', gap: 12 }}>
            <button onClick={() => setSubScreen(null)} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}><ArrowLeft size={20} /></button>
            <h2 style={{ fontSize: 17, fontWeight: 800 }}>Video Learning Hub</h2>
          </div>
          <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 14 }}>
            <div className="card" style={{ padding: 14, background: '#22083D', color: '#fff' }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 10 }}>
                <span style={{ fontWeight: 800, fontSize: 15 }}>{activeVideoDance.flag} {activeVideoDance.name}</span>
                <button className="pill gold" onClick={() => setSubtitlesOn(!subtitlesOn)}>{subtitlesOn ? 'CC On' : 'CC Off'}</button>
              </div>
              <EmbeddedVideo youtubeId={activeVideoDance.youtubeId} title={activeVideoDance.name} autoPlay speed={playbackSpeed} />
              {subtitlesOn && (
                <div style={{ marginTop: 10, padding: '8px 12px', borderRadius: 10, background: 'rgba(255,255,255,0.1)', fontSize: 12, color: '#FDE68A' }}>
                  Step Focus: {activeVideoDance.steps[0].title} — {activeVideoDance.steps[0].desc}
                </div>
              )}
            </div>
            <h3 style={{ fontSize: 15, fontWeight: 800 }}>Select Performance Video</h3>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
              {DANCES.map((d) => (
                <div key={d.id} className="card" style={{ display: 'flex', gap: 12, padding: 10, alignItems: 'center', cursor: 'pointer' }} onClick={() => setActiveVideoDance(d)}>
                  <img src={ytThumb(d.youtubeId)} alt={d.name} style={{ width: 96, height: 64, objectFit: 'cover', borderRadius: 12 }} />
                  <div style={{ flex: 1 }}>
                    <div style={{ fontWeight: 800, fontSize: 13.5 }}>{d.flag} {d.name}</div>
                    <div style={{ fontSize: 11.5, color: '#6C5A82' }}>{d.state}, {d.country} • {d.duration}</div>
                  </div>
                  <span className="pill active"><Play size={12} /> Watch</span>
                </div>
              ))}
            </div>
          </div>
        </div>
      );
    }

    if (subScreen === 'practice') {
      const d = selectedDance;
      const step = d.steps[practiceStep % d.steps.length];
      return (
        <div style={{ paddingBottom: 96 }}>
          <div className="gradient-hero" style={{ padding: '14px 16px', display: 'flex', alignItems: 'center', gap: 12 }}>
            <button onClick={() => setSubScreen('detail')} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}><ArrowLeft size={20} /></button>
            <h2 style={{ fontSize: 17, fontWeight: 800 }}>Practice Studio: {d.name}</h2>
          </div>
          <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 14 }}>
            <div className="card">
              <img src={ytThumb(d.youtubeId)} alt={d.name} style={{ width: '100%', height: 190, objectFit: 'cover' }} />
              <div style={{ padding: 16 }}>
                <span className="pill gold">Step {practiceStep + 1} of {d.steps.length}</span>
                <h3 style={{ fontSize: 19, fontWeight: 800, marginTop: 10 }}>{step.title}</h3>
                <p style={{ fontSize: 13.5, lineHeight: 1.55, color: '#4B3B63', marginTop: 6 }}>{step.desc}</p>
                <div style={{ display: 'flex', gap: 8, marginTop: 16 }}>
                  <button className="pill" onClick={() => setPracticeStep((p) => (p > 0 ? p - 1 : 0))}>Previous</button>
                  <button className="pill" onClick={() => setPracticeStep(practiceStep)}>Repeat</button>
                  <button className="btn-primary" style={{ flex: 1 }} onClick={() => {
                    if (practiceStep + 1 < d.steps.length) setPracticeStep(practiceStep + 1);
                    else if (!completedTutorials.includes(d.id)) setCompletedTutorials([...completedTutorials, d.id]);
                  }}>
                    {practiceStep + 1 < d.steps.length ? 'Next Step' : 'Mark Completed'}
                  </button>
                </div>
              </div>
            </div>
            {completedTutorials.includes(d.id) && (
              <div className="card" style={{ padding: 14, background: '#ECFDF5', color: '#065F46', fontWeight: 700, fontSize: 13 }}>
                <CheckCircle2 size={16} style={{ verticalAlign: 'middle', marginRight: 6 }} />
                Tutorial completed and synced to your Learning Progress!
              </div>
            )}
          </div>
        </div>
      );
    }

    if (subScreen === 'quiz') {
      const q = filteredQuiz[quizIdx % filteredQuiz.length];
      return (
        <div style={{ paddingBottom: 96 }}>
          <div className="gradient-hero" style={{ padding: '14px 16px', display: 'flex', alignItems: 'center', gap: 12 }}>
            <button onClick={() => setSubScreen(null)} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}><ArrowLeft size={20} /></button>
            <h2 style={{ fontSize: 17, fontWeight: 800 }}>Folk Dance Quiz</h2>
          </div>
          <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 12 }}>
            <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap' }}>
              {['All', 'Beginner', 'Intermediate', 'Advanced'].map((lv) => (
                <button key={lv} className={`pill ${quizLevel === lv ? 'active' : ''}`} onClick={() => { setQuizLevel(lv); setQuizIdx(0); setQuizScore(0); setQuizPicked(null); setQuizDone(false); }}>{lv}</button>
              ))}
            </div>
            {quizDone ? (
              <div className="card" style={{ padding: 24, textAlign: 'center' }}>
                <Trophy size={44} color="#E8B949" />
                <h3 style={{ fontSize: 22, fontWeight: 900, marginTop: 10 }}>Score: {quizScore} / {filteredQuiz.length}</h3>
                <p style={{ fontSize: 13, color: '#6C5A82', marginTop: 6 }}>Achievement Badge Unlocked: Cultural Scholar</p>
                <button className="btn-primary" style={{ marginTop: 16 }} onClick={() => { setQuizIdx(0); setQuizScore(0); setQuizPicked(null); setQuizDone(false); }}>Play Again</button>
              </div>
            ) : (
              <div className="card" style={{ padding: 16 }}>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12, fontWeight: 700, color: '#6C5A82' }}>
                  <span>Question {quizIdx + 1} / {filteredQuiz.length}</span>
                  <span>{q.level} • Score {quizScore}</span>
                </div>
                <h3 style={{ fontSize: 16, fontWeight: 800, marginTop: 10 }}>{q.question}</h3>
                <div style={{ display: 'flex', flexDirection: 'column', gap: 8, marginTop: 14 }}>
                  {q.options.map((opt, idx) => {
                    const picked = quizPicked !== null;
                    const isCorrect = idx === q.answer;
                    let bg = '#F5F2FF';
                    if (picked && isCorrect) bg = '#D1FAE5';
                    else if (picked && quizPicked === idx) bg = '#FEE2E2';
                    return (
                      <button
                        key={idx}
                        disabled={picked}
                        onClick={() => {
                          setQuizPicked(idx);
                          if (idx === q.answer) setQuizScore((s) => s + 1);
                        }}
                        style={{ padding: '11px 14px', borderRadius: 12, border: '1px solid #EBE4FF', background: bg, textAlign: 'left', fontWeight: 700, fontSize: 13.5, cursor: 'pointer', color: '#1E0B36' }}
                      >
                        {opt}
                      </button>
                    );
                  })}
                </div>
                {quizPicked !== null && (
                  <div style={{ marginTop: 12, padding: 12, borderRadius: 12, background: '#FAF8FF', fontSize: 12.5, color: '#4B3B63' }}>
                    {q.explanation}
                    <button className="btn-primary" style={{ width: '100%', marginTop: 10 }} onClick={() => {
                      if (quizIdx + 1 < filteredQuiz.length) { setQuizIdx(quizIdx + 1); setQuizPicked(null); }
                      else setQuizDone(true);
                    }}>
                      {quizIdx + 1 < filteredQuiz.length ? 'Next Question' : 'See Results'}
                    </button>
                  </div>
                )}
              </div>
            )}
          </div>
        </div>
      );
    }

    if (subScreen === 'assistant') {
      return (
        <div style={{ paddingBottom: 96 }}>
          <div className="gradient-hero" style={{ padding: '14px 16px', display: 'flex', alignItems: 'center', gap: 12 }}>
            <button onClick={() => setSubScreen(null)} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}><ArrowLeft size={20} /></button>
            <h2 style={{ fontSize: 17, fontWeight: 800 }}>MOVIRA AI Learning Assistant</h2>
          </div>
          <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 10 }}>
            <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap' }}>
              {['Tell me about Garba', 'Karagattam instruments', 'Suggest a Beginner dance'].map((sq) => (
                <button key={sq} className="pill" onClick={() => sendAssistant(sq)}>{sq}</button>
              ))}
            </div>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 8, marginTop: 6 }}>
              {messages.map((m, i) => (
                <div key={i} style={{
                  alignSelf: m.role === 'user' ? 'flex-end' : 'flex-start',
                  maxWidth: '85%',
                  padding: '10px 14px',
                  borderRadius: 16,
                  background: m.role === 'user' ? '#6D28D9' : '#F5F2FF',
                  color: m.role === 'user' ? '#fff' : '#1E0B36',
                  fontSize: 13.5,
                  lineHeight: 1.5
                }}>
                  {m.text}
                </div>
              ))}
            </div>
            <div style={{ display: 'flex', gap: 8, marginTop: 8 }}>
              <input className="input" placeholder="Ask about any folk dance..." value={chatInput} onChange={(e) => setChatInput(e.target.value)} onKeyDown={(e) => e.key === 'Enter' && sendAssistant()} />
              <button className="btn-primary" onClick={() => sendAssistant()}>Ask</button>
            </div>
          </div>
        </div>
      );
    }

    if (subScreen === 'community') {
      return (
        <div style={{ paddingBottom: 96 }}>
          <div className="gradient-hero" style={{ padding: '14px 16px', display: 'flex', alignItems: 'center', gap: 12 }}>
            <button onClick={() => setSubScreen(null)} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}><ArrowLeft size={20} /></button>
            <h2 style={{ fontSize: 17, fontWeight: 800 }}>Cultural Community</h2>
          </div>
          <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 12 }}>
            <div className="card" style={{ padding: 12, display: 'flex', gap: 8 }}>
              <input className="input" placeholder="Share a dance discovery or tip..." value={newPostText} onChange={(e) => setNewPostText(e.target.value)} />
              <button className="btn-primary" onClick={() => {
                if (!newPostText.trim()) return;
                setPosts([{ id: `p${Date.now()}`, author: user.name, location: 'MOVIRA Community', danceId: 'garba', title: 'Community Note', body: newPostText.trim(), likes: 1, comments: [] }, ...posts]);
                setNewPostText('');
              }}>Post</button>
            </div>
            {posts.map((p) => (
              <div key={p.id} className="card" style={{ padding: 14 }}>
                <div style={{ fontWeight: 800, fontSize: 13.5 }}>{p.author} <span style={{ fontWeight: 500, color: '#6C5A82', fontSize: 11.5 }}>• {p.location}</span></div>
                <div style={{ fontWeight: 700, fontSize: 14, marginTop: 6 }}>{p.title}</div>
                <p style={{ fontSize: 13, color: '#4B3B63', marginTop: 4 }}>{p.body}</p>
                <div style={{ display: 'flex', gap: 10, marginTop: 10 }}>
                  <button className="pill" onClick={() => setPosts((ps) => ps.map((x) => (x.id === p.id ? { ...x, likes: x.likes + 1 } : x)))}>
                    <Heart size={13} /> {p.likes}
                  </button>
                  <span className="pill"><MessageCircle size={13} /> {p.comments.length}</span>
                </div>
              </div>
            ))}
          </div>
        </div>
      );
    }

    if (subScreen === 'offline' || subScreen === 'progress' || subScreen === 'notifications') {
      return (
        <div style={{ paddingBottom: 96 }}>
          <div className="gradient-hero" style={{ padding: '14px 16px', display: 'flex', alignItems: 'center', gap: 12 }}>
            <button onClick={() => setSubScreen(null)} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}><ArrowLeft size={20} /></button>
            <h2 style={{ fontSize: 17, fontWeight: 800 }}>
              {subScreen === 'offline' ? 'Offline Learning' : subScreen === 'progress' ? 'Learning Progress' : 'Notification Center'}
            </h2>
          </div>
          <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 12 }}>
            {subScreen === 'offline' && DANCES.filter((d) => offlineIds.includes(d.id)).map((d) => (
              <div key={d.id} className="card" style={{ display: 'flex', gap: 12, padding: 10, alignItems: 'center' }} onClick={() => openDanceDetail(d)}>
                <img src={ytThumb(d.youtubeId)} alt={d.name} style={{ width: 72, height: 56, objectFit: 'cover', borderRadius: 10 }} />
                <div style={{ flex: 1 }}>
                  <div style={{ fontWeight: 800 }}>{d.flag} {d.name}</div>
                  <div style={{ fontSize: 11.5, color: '#6C5A82' }}>Available Offline • {d.steps.length} steps</div>
                </div>
              </div>
            ))}
            {subScreen === 'progress' && (
              <div className="card" style={{ padding: 16 }}>
                <h3 style={{ fontSize: 16, fontWeight: 800 }}>Weekly Cultural Activity</h3>
                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2,1fr)', gap: 10, marginTop: 12 }}>
                  <div style={{ background: '#F5F2FF', padding: 12, borderRadius: 14 }}><b>{savedIds.length}</b><div style={{ fontSize: 12 }}>Saved Dances</div></div>
                  <div style={{ background: '#FEF6DC', padding: 12, borderRadius: 14 }}><b>{completedTutorials.length}</b><div style={{ fontSize: 12 }}>Tutorials Done</div></div>
                  <div style={{ background: '#F5F2FF', padding: 12, borderRadius: 14 }}><b>{quizScore}</b><div style={{ fontSize: 12 }}>Quiz Points</div></div>
                  <div style={{ background: '#FEF6DC', padding: 12, borderRadius: 14 }}><b>5 Days</b><div style={{ fontSize: 12 }}>Learning Streak</div></div>
                </div>
              </div>
            )}
            {subScreen === 'notifications' && notifications.map((n) => (
              <div key={n.id} className="card" style={{ padding: 14, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                <div>
                  <div style={{ fontWeight: 800, fontSize: 13.5 }}>{n.title}</div>
                  <div style={{ fontSize: 12, color: '#6C5A82' }}>{n.body}</div>
                </div>
                <button className={`pill ${n.enabled ? 'active' : ''}`} onClick={() => setNotifications((ns) => ns.map((x) => (x.id === n.id ? { ...x, enabled: !x.enabled } : x)))}>
                  {n.enabled ? 'On' : 'Off'}
                </button>
              </div>
            ))}
          </div>
        </div>
      );
    }

    return null;
  };

  return (
    <div className="movira-shell">
      {subScreen ? renderSubScreen() : (
        <div style={{ paddingBottom: 96 }}>
          {tab === 'home' && (
            <div>
              <div className="gradient-hero" style={{ padding: '20px 18px 22px', borderBottomLeftRadius: 28, borderBottomRightRadius: 28 }}>
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                  <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
                    <MoviraEmblem size={40} />
                    <div>
                      <div style={{ fontSize: 11.5, color: '#FDE68A', fontWeight: 700 }}>NAMASTE, {user.name.toUpperCase()}</div>
                      <div style={{ fontSize: 18, fontWeight: 900 }}>MOVIRA Heritage</div>
                    </div>
                  </div>
                  <div style={{ display: 'flex', gap: 8 }}>
                    <button onClick={() => setSubScreen('notifications')} style={{ background: 'rgba(255,255,255,0.16)', border: 'none', borderRadius: 12, padding: 8, color: '#fff', cursor: 'pointer' }}><Bell size={18} /></button>
                    <button onClick={() => setSubScreen('assistant')} style={{ background: '#E8B949', border: 'none', borderRadius: 12, padding: 8, color: '#22083D', cursor: 'pointer' }}><Sparkles size={18} /></button>
                  </div>
                </div>
                <div style={{ marginTop: 14, position: 'relative' }}>
                  <Search size={16} style={{ position: 'absolute', left: 12, top: 12, color: '#6C5A82' }} />
                  <input className="input" style={{ paddingLeft: 36, background: '#fff' }} placeholder="Search dance, state, country, instrument..." value={searchQuery} onChange={(e) => setSearchQuery(e.target.value)} />
                </div>
              </div>

              <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 14 }}>
                {/* Quick Feature Shortcuts */}
                <div style={{ display: 'flex', gap: 8, overflowX: 'auto', paddingBottom: 2 }}>
                  <button className="pill gold" onClick={() => setSubScreen('video')}><Video size={13} /> Video Hub</button>
                  <button className="pill" onClick={() => setSubScreen('quiz')}><HelpCircle size={13} /> Quiz</button>
                  <button className="pill" onClick={() => setSubScreen('assistant')}><Sparkles size={13} /> AI Guide</button>
                  <button className="pill" onClick={() => setSubScreen('community')}><MessageCircle size={13} /> Community</button>
                  <button className="pill" onClick={() => setSubScreen('progress')}><Award size={13} /> Progress</button>
                  <button className="pill" onClick={() => setSubScreen('offline')}><Download size={13} /> Offline</button>
                </div>

                {/* Filters & Grid/List toggle */}
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                  <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap' }}>
                    {['All', 'India', 'World', 'Beginner', 'Advanced'].map((f) => (
                      <button key={f} className={`pill ${regionFilter === f ? 'active' : ''}`} onClick={() => setRegionFilter(f)}>{f}</button>
                    ))}
                  </div>
                  <button className="pill" onClick={() => setViewMode(viewMode === 'grid' ? 'list' : 'grid')}>
                    {viewMode === 'grid' ? <List size={14} /> : <Grid size={14} />}
                  </button>
                </div>

                {/* Dance Cards with REAL unique YouTube thumbnails */}
                <div className={viewMode === 'grid' ? 'grid-2' : ''} style={viewMode === 'list' ? { display: 'flex', flexDirection: 'column', gap: 12 } : {}}>
                  {filteredDances.map((d) => {
                    const isSaved = savedIds.includes(d.id);
                    return (
                      <div key={d.id} className="card" style={{ cursor: 'pointer', display: viewMode === 'list' ? 'flex' : 'block' }} onClick={() => openDanceDetail(d)}>
                        <div style={{ position: 'relative', width: viewMode === 'list' ? 128 : '100%' }}>
                          <img src={ytThumb(d.youtubeId)} alt={d.name} style={{ width: '100%', height: viewMode === 'list' ? '100%' : 124, objectFit: 'cover', display: 'block' }} />
                          <span style={{ position: 'absolute', left: 8, bottom: 8, background: 'rgba(255,255,255,0.92)', color: '#22083D', padding: '2px 8px', borderRadius: 99, fontSize: 10.5, fontWeight: 800 }}>
                            {d.level}
                          </span>
                          <button
                            onClick={(e) => { e.stopPropagation(); toggleSave(d.id); }}
                            style={{ position: 'absolute', right: 8, top: 8, background: isSaved ? '#E8B949' : 'rgba(34,8,61,0.72)', color: isSaved ? '#22083D' : '#fff', border: 'none', borderRadius: 10, padding: 6, cursor: 'pointer' }}
                          >
                            <Bookmark size={14} />
                          </button>
                        </div>
                        <div style={{ padding: 12, flex: 1 }}>
                          <div style={{ fontWeight: 800, fontSize: 14.5 }}>{d.flag} {d.name}</div>
                          <div style={{ fontSize: 11.5, color: '#6D28D9', fontWeight: 700, marginTop: 2 }}>{d.state}, {d.country}</div>
                          <p style={{ fontSize: 11.5, color: '#6C5A82', marginTop: 5, display: '-webkit-box', WebkitLineClamp: 2, WebkitBoxOrient: 'vertical', overflow: 'hidden' }}>
                            {d.shortDescription}
                          </p>
                          <div style={{ fontSize: 11.5, fontWeight: 800, color: '#22083D', marginTop: 8 }}>Explore More →</div>
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>
            </div>
          )}

          {tab === 'explore' && (
            <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 14 }}>
              <h2 style={{ fontSize: 20, fontWeight: 900 }}>Explore Cultural Traditions</h2>
              <input className="input" placeholder="Search by dance, state, country, costume, music..." value={searchQuery} onChange={(e) => setSearchQuery(e.target.value)} />
              <div>
                <div style={{ fontSize: 12, fontWeight: 700, color: '#6C5A82', marginBottom: 6 }}>Recent & Popular Searches</div>
                <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap' }}>
                  {recentSearches.map((s) => (
                    <button key={s} className="pill" onClick={() => setSearchQuery(s)}>{s}</button>
                  ))}
                </div>
              </div>
              <div style={{ display: 'flex', gap: 8 }}>
                <button className="pill active" onClick={() => setRegionFilter('India')}>🇮🇳 Indian Folk ({DANCES.filter((d) => d.country === 'India').length})</button>
                <button className="pill gold" onClick={() => setRegionFilter('World')}><Globe size={13} /> World Folk ({DANCES.filter((d) => d.country !== 'India').length})</button>
              </div>
              <div className="grid-2">
                {filteredDances.map((d) => (
                  <div key={d.id} className="card" style={{ cursor: 'pointer' }} onClick={() => openDanceDetail(d)}>
                    <img src={ytThumb(d.youtubeId)} alt={d.name} style={{ width: '100%', height: 110, objectFit: 'cover' }} />
                    <div style={{ padding: 10 }}>
                      <div style={{ fontWeight: 800, fontSize: 13.5 }}>{d.flag} {d.name}</div>
                      <div style={{ fontSize: 11, color: '#6C5A82' }}>{d.category}</div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {tab === 'saved' && (
            <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 14 }}>
              <h2 style={{ fontSize: 20, fontWeight: 900 }}>My Collections & Saved</h2>
              <div style={{ display: 'flex', gap: 8 }}>
                <input className="input" placeholder="Create new collection..." value={newColName} onChange={(e) => setNewColName(e.target.value)} />
                <button className="btn-primary" onClick={() => {
                  if (!newColName.trim()) return;
                  setCollections([...collections, { id: `c${Date.now()}`, name: newColName.trim(), items: savedIds.slice(0, 2) }]);
                  setNewColName('');
                }}><Plus size={16} /></button>
              </div>
              {collections.map((c) => (
                <div key={c.id} className="card" style={{ padding: 14 }}>
                  <div style={{ fontWeight: 800, fontSize: 14.5 }}>{c.name}</div>
                  <div style={{ fontSize: 12, color: '#6C5A82', marginTop: 4 }}>{c.items.length} saved items</div>
                </div>
              ))}
              <h3 style={{ fontSize: 15, fontWeight: 800 }}>Bookmarked Folk Dances ({savedIds.length})</h3>
              <div className="grid-2">
                {DANCES.filter((d) => savedIds.includes(d.id)).map((d) => (
                  <div key={d.id} className="card" style={{ cursor: 'pointer' }} onClick={() => openDanceDetail(d)}>
                    <img src={ytThumb(d.youtubeId)} alt={d.name} style={{ width: '100%', height: 105, objectFit: 'cover' }} />
                    <div style={{ padding: 10 }}>
                      <div style={{ fontWeight: 800, fontSize: 13.5 }}>{d.flag} {d.name}</div>
                      <div style={{ fontSize: 11, color: '#6C5A82' }}>{d.state}</div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {tab === 'profile' && (
            <div style={{ padding: 16, display: 'flex', flexDirection: 'column', gap: 14 }}>
              <div className="gradient-hero" style={{ borderRadius: 24, padding: 20, display: 'flex', alignItems: 'center', gap: 14 }}>
                <MoviraEmblem size={60} />
                <div>
                  <h2 style={{ fontSize: 19, fontWeight: 900 }}>{user.name}</h2>
                  <div style={{ fontSize: 12.5, opacity: 0.9 }}>{user.email}</div>
                  <span className="pill gold" style={{ marginTop: 6 }}>{user.level} Dancer</span>
                </div>
              </div>
              <div className="card" style={{ padding: 16 }}>
                <h3 style={{ fontSize: 15, fontWeight: 800, marginBottom: 10 }}>Statistics</h3>
                <div style={{ display: 'flex', justifyContent: 'space-around', textAlign: 'center' }}>
                  <div><b>{savedIds.length}</b><div style={{ fontSize: 11.5, color: '#6C5A82' }}>Saved</div></div>
                  <div><b>{completedTutorials.length}</b><div style={{ fontSize: 11.5, color: '#6C5A82' }}>Completed</div></div>
                  <div><b>{quizScore}</b><div style={{ fontSize: 11.5, color: '#6C5A82' }}>Quiz Score</div></div>
                </div>
              </div>
              <button className="btn-primary" onClick={() => setSubScreen('progress')}>View Progress Dashboard</button>
              <button className="pill" style={{ justifyContent: 'center', padding: 12 }} onClick={() => setStage('auth')}>Switch Account / Sign Out</button>
            </div>
          )}
        </div>
      )}

      {/* Share Card Modal */}
      {shareItem && (
        <div style={{ position: 'fixed', inset: 0, background: 'rgba(18,4,36,0.68)', display: 'flex', alignItems: 'center', justifyContent: 'center', padding: 20, zIndex: 60 }} onClick={() => setShareItem(null)}>
          <div className="card" style={{ width: '100%', maxWidth: 360, padding: 18 }} onClick={(e) => e.stopPropagation()}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 12 }}>
              <MoviraEmblem size={36} />
              <div>
                <div style={{ fontWeight: 900, fontSize: 15 }}>Share {shareItem.name}</div>
                <div style={{ fontSize: 11.5, color: '#6C5A82' }}>movira://dance/{shareItem.id}</div>
              </div>
            </div>
            <img src={ytThumb(shareItem.youtubeId)} alt={shareItem.name} style={{ width: '100%', height: 140, objectFit: 'cover', borderRadius: 14 }} />
            <p style={{ fontSize: 12.5, color: '#4B3B63', marginTop: 10 }}>{shareItem.shortDescription}</p>
            <div style={{ display: 'flex', gap: 8, marginTop: 14 }}>
              <a className="btn-primary" style={{ flex: 1, textDecoration: 'none' }} href={`https://wa.me/?text=${encodeURIComponent(`Discover ${shareItem.name} (${shareItem.state}, ${shareItem.country}) on MOVIRA! https://youtu.be/${shareItem.youtubeId}`)}`} target="_blank" rel="noreferrer">WhatsApp</a>
              <button className="pill" onClick={() => setShareItem(null)}>Close</button>
            </div>
          </div>
        </div>
      )}

      {/* Bottom Navigation */}
      <nav className="bottom-nav">
        {[
          { id: 'home', label: 'Home', icon: Home },
          { id: 'explore', label: 'Explore', icon: Compass },
          { id: 'saved', label: 'Saved', icon: Bookmark },
          { id: 'profile', label: 'Profile', icon: User }
        ].map((item) => {
          const Icon = item.icon;
          const active = tab === item.id && !subScreen;
          return (
            <button key={item.id} className={`nav-btn ${active ? 'active' : ''}`} onClick={() => { setTab(item.id); setSubScreen(null); }}>
              <Icon size={18} />
              <span>{item.label}</span>
            </button>
          );
        })}
      </nav>
    </div>
  );
}
