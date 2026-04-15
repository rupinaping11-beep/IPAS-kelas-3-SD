<!doctype html>
<html lang="id" class="h-full">
 <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <script src="https://cdn.tailwindcss.com/3.4.17"></script>
  <script src="https://cdn.jsdelivr.net/npm/lucide@0.263.0/dist/umd/lucide.min.js"></script>
  <script src="/_sdk/element_sdk.js"></script>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&amp;display=swap" rel="stylesheet">
  <style>
* { font-family: 'Nunito', sans-serif; }

@keyframes float { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-8px)} }
@keyframes rain { 0%{transform:translateY(-10px);opacity:0} 50%{opacity:1} 100%{transform:translateY(20px);opacity:0} }
@keyframes steamUp { 0%{transform:translateY(0) scale(1);opacity:.7} 100%{transform:translateY(-30px) scale(1.3);opacity:0} }
@keyframes cloudMove { 0%,100%{transform:translateX(0)} 50%{transform:translateX(10px)} }
@keyframes pulse { 0%,100%{transform:scale(1)} 50%{transform:scale(1.05)} }
@keyframes fadeSlideUp { from{opacity:0;transform:translateY(20px)} to{opacity:1;transform:translateY(0)} }
@keyframes waveMove { 0%{transform:translateX(0)} 100%{transform:translateX(-50%)} }
@keyframes sparkle { 0%,100%{opacity:0;transform:scale(0)} 50%{opacity:1;transform:scale(1)} }

.float { animation: float 3s ease-in-out infinite; }
.rain-drop { animation: rain 1.2s ease-in infinite; }
.steam { animation: steamUp 2s ease-out infinite; }
.cloud-move { animation: cloudMove 4s ease-in-out infinite; }
.pulse-soft { animation: pulse 2s ease-in-out infinite; }
.fade-up { animation: fadeSlideUp .6s ease-out both; }

.wave-container { overflow: hidden; position: relative; height: 30px; }
.wave-bar { position: absolute; bottom: 0; width: 200%; height: 100%; animation: waveMove 3s linear infinite; }

.step-card { transition: all .3s ease; cursor: pointer; }
.step-card:hover { transform: translateY(-4px); box-shadow: 0 12px 30px rgba(0,0,0,.12); }
.step-card.active { ring: 3px; transform: scale(1.02); }

.quiz-btn { transition: all .2s ease; }
.quiz-btn:hover { transform: translateY(-2px); }
.quiz-btn:active { transform: scale(.97); }

.tab-btn { transition: all .25s ease; }
.tab-btn.active-tab { transform: translateY(-2px); }

.scene-element { transition: all .5s ease; }
.progress-fill { transition: width .5s ease; }

body { background: #0f172a; }
</style>
  <style>body { box-sizing: border-box; }</style>
  <script src="/_sdk/data_sdk.js" type="text/javascript"></script>
 </head>
 <body class="h-full">
  <div id="app" class="h-full w-full overflow-auto" style="background: linear-gradient(135deg, #0c4a6e 0%, #164e63 40%, #134e4a 100%);"><!-- Header -->
   <header class="relative px-4 pt-6 pb-4 text-center">
    <div class="absolute top-3 left-4 text-3xl float" style="animation-delay:.2s">
     ☁️
    </div>
    <div class="absolute top-5 right-6 text-2xl float" style="animation-delay:.8s">
     🌤️
    </div>
    <h1 id="el-title" class="text-3xl md:text-4xl font-900 text-white drop-shadow-lg">💧 Siklus Air 💧</h1>
    <p id="el-subtitle" class="text-cyan-200 font-600 mt-1 text-sm md:text-base">IPAS Kelas 3 SD</p>
   </header><!-- Tabs -->
   <nav class="flex justify-center gap-2 px-4 mb-4" role="tablist"><button onclick="switchTab('belajar')" id="tab-belajar" class="tab-btn active-tab px-4 py-2 rounded-full text-sm font-700 bg-cyan-400 text-cyan-950 shadow-lg" role="tab" aria-selected="true">📖 Belajar</button> <button onclick="switchTab('animasi')" id="tab-animasi" class="tab-btn px-4 py-2 rounded-full text-sm font-700 bg-white/20 text-white" role="tab" aria-selected="false">🎬 Animasi</button> <button onclick="switchTab('kuis')" id="tab-kuis" class="tab-btn px-4 py-2 rounded-full text-sm font-700 bg-white/20 text-white" role="tab" aria-selected="false">🧠 Kuis</button>
   </nav><!-- ==================== TAB: BELAJAR ==================== -->
   <section id="panel-belajar" class="px-4 pb-8 max-w-2xl mx-auto" role="tabpanel"><!-- Animated Scene -->
    <div class="relative rounded-2xl overflow-hidden mb-6 shadow-2xl" style="background: linear-gradient(180deg, #38bdf8 0%, #7dd3fc 40%, #bae6fd 70%, #22d3ee 85%, #0891b2 100%); height: 220px;"><!-- Sun -->
     <div class="absolute top-3 right-4 text-5xl float">
      🌞
     </div><!-- Clouds -->
     <div class="absolute top-4 left-6 text-4xl cloud-move">
      ☁️
     </div>
     <div class="absolute top-8 left-1/2 text-3xl cloud-move" style="animation-delay:1s">
      ⛅
     </div><!-- Rain -->
     <div class="absolute top-16 left-10 text-lg rain-drop" style="animation-delay:.1s">
      💧
     </div>
     <div class="absolute top-14 left-14 text-sm rain-drop" style="animation-delay:.4s">
      💧
     </div>
     <div class="absolute top-16 left-20 text-lg rain-drop" style="animation-delay:.7s">
      💧
     </div><!-- Mountain -->
     <div class="absolute bottom-8 left-1/2 -translate-x-1/2 text-6xl">
      🏔️
     </div><!-- Steam/Evaporation arrows -->
     <div class="absolute bottom-12 right-10 text-xl steam" style="animation-delay:0s">
      ♨️
     </div>
     <div class="absolute bottom-14 right-16 text-lg steam" style="animation-delay:.6s">
      ♨️
     </div>
     <div class="absolute bottom-10 right-24 text-xl steam" style="animation-delay:1.2s">
      ♨️
     </div><!-- Water -->
     <div class="absolute bottom-0 left-0 right-0 h-10 bg-gradient-to-t from-cyan-700 to-cyan-500/70 flex items-center justify-center gap-3 overflow-hidden"><span class="text-lg">🌊</span><span class="text-sm">🐟</span><span class="text-lg">🌊</span><span class="text-sm">🐠</span><span class="text-lg">🌊</span>
     </div><!-- Labels -->
     <div class="absolute top-1 left-1/2 -translate-x-1/2 bg-white/80 backdrop-blur rounded-full px-3 py-0.5 text-xs font-700 text-cyan-800">
      ☁️ Kondensasi
     </div>
     <div class="absolute bottom-12 left-2 bg-white/80 backdrop-blur rounded-full px-2 py-0.5 text-xs font-700 text-orange-700">
      🌞 Evaporasi
     </div>
     <div class="absolute top-20 left-6 bg-white/80 backdrop-blur rounded-full px-2 py-0.5 text-xs font-700 text-blue-800">
      🌧️ Presipitasi
     </div>
    </div><!-- Step Cards -->
    <h2 class="text-white font-800 text-lg mb-3 text-center">🔄 Tahapan Siklus Air</h2>
    <div id="steps-container" class="space-y-3"></div><!-- Fun Fact -->
    <div class="mt-5 bg-yellow-400/20 border-2 border-yellow-400/40 rounded-2xl p-4 text-center">
     <p class="text-2xl mb-1">🤓</p>
     <p class="text-yellow-100 font-700 text-sm">Tahukah kamu? Air yang kita minum hari ini mungkin pernah diminum dinosaurus jutaan tahun lalu! 🦕💧</p>
    </div>
   </section><!-- ==================== TAB: ANIMASI ==================== -->
   <section id="panel-animasi" class="px-4 pb-8 max-w-2xl mx-auto hidden" role="tabpanel">
    <div class="bg-white/10 backdrop-blur rounded-2xl p-5 text-center">
     <h2 class="text-white font-800 text-xl mb-4">🎬 Perjalanan Si Tetesan Air</h2>
     <div id="anim-stage" class="relative rounded-xl overflow-hidden mx-auto shadow-xl" style="background: linear-gradient(180deg,#60a5fa 0%,#93c5fd 60%,#3b82f6 100%); height:250px; max-width:400px;">
      <div id="droplet" class="absolute text-4xl transition-all duration-1000" style="left:50%;top:70%;transform:translate(-50%,-50%)">
       💧
      </div>
      <div id="anim-label" class="absolute bottom-3 left-0 right-0 text-center"><span class="bg-white/90 backdrop-blur rounded-full px-4 py-1 text-sm font-700 text-blue-800">Klik Mulai untuk memulai!</span>
      </div>
     </div>
     <div class="flex justify-center gap-3 mt-4"><button onclick="startAnimation()" class="quiz-btn bg-emerald-400 hover:bg-emerald-300 text-emerald-950 font-700 px-5 py-2 rounded-full text-sm shadow-lg">▶️ Mulai</button> <button onclick="resetAnimation()" class="quiz-btn bg-white/20 hover:bg-white/30 text-white font-700 px-5 py-2 rounded-full text-sm">🔄 Ulang</button>
     </div>
     <div id="anim-narration" class="mt-4 bg-white/10 rounded-xl p-3 text-cyan-100 text-sm font-600 min-h-[60px] flex items-center justify-center">
      Tekan tombol <strong>Mulai</strong> untuk melihat perjalanan si tetesan air! 🚀
     </div>
    </div>
   </section><!-- ==================== TAB: KUIS ==================== -->
   <section id="panel-kuis" class="px-4 pb-8 max-w-2xl mx-auto hidden" role="tabpanel">
    <div class="bg-white/10 backdrop-blur rounded-2xl p-5">
     <div class="flex items-center justify-between mb-4">
      <h2 class="text-white font-800 text-xl">🧠 Kuis Siklus Air</h2><span id="score-display" class="bg-yellow-400 text-yellow-950 font-800 px-3 py-1 rounded-full text-sm">⭐ 0/5</span>
     </div>
     <div class="bg-white/5 rounded-xl h-3 mb-4 overflow-hidden">
      <div id="quiz-progress" class="progress-fill h-full bg-gradient-to-r from-cyan-400 to-emerald-400 rounded-xl" style="width:0%"></div>
     </div>
     <div id="quiz-area"></div>
     <div id="quiz-result" class="hidden text-center py-6"></div>
    </div>
   </section>
  </div>
  <script>
// ===== DATA =====
const steps = [
  { emoji:"🌞", title:"Evaporasi", desc:"Panas matahari membuat air di laut, sungai, dan danau menguap menjadi uap air yang naik ke langit.", color:"from-orange-500 to-amber-400", icon:"☀️🌊→♨️" },
  { emoji:"☁️", title:"Kondensasi", desc:"Uap air yang naik ke langit menjadi dingin dan berubah menjadi titik-titik air kecil yang membentuk awan.", color:"from-sky-400 to-blue-300", icon:"♨️→☁️" },
  { emoji:"🌧️", title:"Presipitasi", desc:"Ketika awan sudah penuh dengan titik-titik air, air akan jatuh sebagai hujan, salju, atau hujan es.", color:"from-blue-500 to-indigo-400", icon:"☁️→🌧️" },
  { emoji:"🏞️", title:"Aliran (Run Off)", desc:"Air hujan mengalir di permukaan tanah menuju sungai, danau, dan kembali ke laut.", color:"from-emerald-500 to-teal-400", icon:"🌧️→🏞️→🌊" },
  { emoji:"🌱", title:"Infiltrasi", desc:"Sebagian air hujan meresap ke dalam tanah dan menjadi air tanah yang digunakan oleh tumbuhan.", color:"from-green-600 to-lime-400", icon:"💧→🌍→🌱" }
];

const quizData = [
  { q:"Apa nama proses air menguap karena panas matahari?", opts:["Kondensasi","Evaporasi","Presipitasi","Infiltrasi"], ans:1 },
  { q:"Uap air berubah menjadi awan disebut proses?", opts:["Evaporasi","Infiltrasi","Kondensasi","Aliran"], ans:2 },
  { q:"Hujan turun dari awan disebut?", opts:["Kondensasi","Evaporasi","Infiltrasi","Presipitasi"], ans:3 },
  { q:"Air yang meresap ke dalam tanah disebut?", opts:["Presipitasi","Infiltrasi","Evaporasi","Kondensasi"], ans:1 },
  { q:"Siklus air terjadi berulang-ulang karena?", opts:["Energi matahari","Angin kencang","Gempa bumi","Gunung meletus"], ans:0 }
];

// ===== RENDER STEPS =====
const stepsContainer = document.getElementById('steps-container');
steps.forEach((s, i) => {
  const card = document.createElement('div');
  card.className = `step-card bg-gradient-to-r ${s.color} rounded-2xl p-4 flex items-start gap-3 fade-up shadow-lg`;
  card.style.animationDelay = `${i * .1}s`;
  card.innerHTML = `
    <div class="text-4xl flex-shrink-0 mt-1">${s.emoji}</div>
    <div class="flex-1 min-w-0">
      <div class="flex items-center gap-2 mb-1">
        <span class="bg-white/30 rounded-full px-2 py-0.5 text-xs font-800 text-white">${i+1}</span>
        <h3 class="font-800 text-white text-base">${s.title}</h3>
      </div>
      <p class="text-white/90 text-sm font-600 leading-relaxed">${s.desc}</p>
      <p class="mt-1 text-lg tracking-wider">${s.icon}</p>
    </div>`;
  stepsContainer.appendChild(card);
});

// ===== TABS =====
function switchTab(tab) {
  ['belajar','animasi','kuis'].forEach(t => {
    document.getElementById('panel-'+t).classList.toggle('hidden', t!==tab);
    const btn = document.getElementById('tab-'+t);
    if(t===tab){ btn.className='tab-btn active-tab px-4 py-2 rounded-full text-sm font-700 bg-cyan-400 text-cyan-950 shadow-lg'; btn.setAttribute('aria-selected','true'); }
    else { btn.className='tab-btn px-4 py-2 rounded-full text-sm font-700 bg-white/20 text-white'; btn.setAttribute('aria-selected','false'); }
  });
}

// ===== ANIMATION =====
const animSteps = [
  { pos:{left:'70%',top:'75%'}, emoji:'💧', bg:'linear-gradient(180deg,#60a5fa 0%,#93c5fd 60%,#1e40af 100%)', label:'Si Tetesan tinggal di laut 🌊', narr:'Hai! Aku si Tetesan Air. Aku tinggal di laut yang luas dan indah! 🌊' },
  { pos:{left:'70%',top:'15%'}, emoji:'♨️', bg:'linear-gradient(180deg,#f59e0b 0%,#fbbf24 30%,#60a5fa 60%,#1e40af 100%)', label:'Matahari memanaskan air! ☀️', narr:'Waduh, matahari panas sekali! Aku mulai menguap dan terbang ke atas! Proses ini namanya EVAPORASI ☀️♨️' },
  { pos:{left:'30%',top:'12%'}, emoji:'☁️', bg:'linear-gradient(180deg,#e2e8f0 0%,#94a3b8 30%,#60a5fa 70%,#1e40af 100%)', label:'Berubah jadi awan! ☁️', narr:'Brrr... di atas dingin! Aku dan teman-temanku berkumpul membentuk awan. Ini namanya KONDENSASI ☁️❄️' },
  { pos:{left:'30%',top:'55%'}, emoji:'🌧️', bg:'linear-gradient(180deg,#64748b 0%,#94a3b8 20%,#60a5fa 60%,#1e40af 100%)', label:'Hujan turun! 🌧️', narr:'Awan sudah penuh! Saatnya turun sebagai hujan! Byuuurr! Ini namanya PRESIPITASI 🌧️💦' },
  { pos:{left:'50%',top:'75%'}, emoji:'💧', bg:'linear-gradient(180deg,#60a5fa 0%,#93c5fd 60%,#1e40af 100%)', label:'Kembali ke laut! 🌊', narr:'Aku mengalir lewat sungai dan kembali ke laut. Dan siklus ini akan berulang terus! 🔄🌊' }
];
let animIdx = 0, animRunning = false;

function startAnimation() {
  if(animRunning) return;
  animRunning = true;
  animIdx = 0;
  playAnimStep();
}
function playAnimStep() {
  if(animIdx >= animSteps.length){ animRunning=false; return; }
  const s = animSteps[animIdx];
  const drop = document.getElementById('droplet');
  const stage = document.getElementById('anim-stage');
  const label = document.getElementById('anim-label');
  const narr = document.getElementById('anim-narration');
  stage.style.background = s.bg;
  drop.style.left = s.pos.left; drop.style.top = s.pos.top;
  drop.textContent = s.emoji;
  label.innerHTML = `<span class="bg-white/90 backdrop-blur rounded-full px-4 py-1 text-sm font-700 text-blue-800">${s.label}</span>`;
  narr.innerHTML = s.narr;
  animIdx++;
  setTimeout(()=> playAnimStep(), 2500);
}
function resetAnimation() {
  animRunning = false; animIdx = 0;
  const drop = document.getElementById('droplet');
  drop.style.left='50%'; drop.style.top='70%'; drop.textContent='💧';
  document.getElementById('anim-stage').style.background='linear-gradient(180deg,#60a5fa 0%,#93c5fd 60%,#3b82f6 100%)';
  document.getElementById('anim-label').innerHTML='<span class="bg-white/90 backdrop-blur rounded-full px-4 py-1 text-sm font-700 text-blue-800">Klik Mulai untuk memulai!</span>';
  document.getElementById('anim-narration').innerHTML='Tekan tombol <strong>Mulai</strong> untuk melihat perjalanan si tetesan air! 🚀';
}

// ===== QUIZ =====
let qIdx=0, score=0;
function renderQuiz() {
  const area = document.getElementById('quiz-area');
  const res = document.getElementById('quiz-result');
  if(qIdx >= quizData.length){ showResult(); return; }
  res.classList.add('hidden'); area.classList.remove('hidden');
  const q = quizData[qIdx];
  document.getElementById('quiz-progress').style.width = `${(qIdx/quizData.length)*100}%`;
  document.getElementById('score-display').textContent = `⭐ ${score}/${quizData.length}`;
  const optColors = ['bg-cyan-500 hover:bg-cyan-400','bg-emerald-500 hover:bg-emerald-400','bg-violet-500 hover:bg-violet-400','bg-amber-500 hover:bg-amber-400'];
  area.innerHTML = `
    <p class="text-white/60 text-xs font-700 mb-1">Pertanyaan ${qIdx+1} dari ${quizData.length}</p>
    <p class="text-white font-800 text-lg mb-4">${q.q}</p>
    <div class="grid grid-cols-1 gap-2">
      ${q.opts.map((o,i)=>`<button onclick="answer(${i})" class="quiz-btn ${optColors[i]} text-white font-700 py-3 px-4 rounded-xl text-sm text-left shadow-md">${'ABCD'[i]}. ${o}</button>`).join('')}
    </div>
    <div id="feedback" class="mt-3 text-center min-h-[40px]"></div>`;
}
function answer(idx) {
  const q = quizData[qIdx];
  const fb = document.getElementById('feedback');
  const btns = document.querySelectorAll('#quiz-area .quiz-btn');
  btns.forEach(b => b.disabled = true);
  if(idx === q.ans){
    score++;
    fb.innerHTML = '<p class="text-emerald-300 font-800 text-lg fade-up">✅ Benar! Hebat! 🎉</p>';
    btns[idx].classList.add('ring-4','ring-emerald-300');
  } else {
    fb.innerHTML = `<p class="text-rose-300 font-800 text-lg fade-up">❌ Belum tepat. Jawaban yang benar: <strong>${q.opts[q.ans]}</strong></p>`;
    btns[idx].classList.add('ring-4','ring-rose-400');
    btns[q.ans].classList.add('ring-4','ring-emerald-300');
  }
  document.getElementById('score-display').textContent = `⭐ ${score}/${quizData.length}`;
  setTimeout(()=>{ qIdx++; renderQuiz(); }, 1800);
}
function showResult() {
  document.getElementById('quiz-area').classList.add('hidden');
  document.getElementById('quiz-progress').style.width = '100%';
  const res = document.getElementById('quiz-result');
  res.classList.remove('hidden');
  const pct = (score/quizData.length)*100;
  let msg, em;
  if(pct===100){ msg='SEMPURNA! Kamu luar biasa!'; em='🏆🌟🎉'; }
  else if(pct>=60){ msg='Bagus! Terus belajar ya!'; em='👏😊⭐'; }
  else { msg='Ayo belajar lagi dan coba lagi!'; em='💪📖🔄'; }
  res.innerHTML = `
    <div class="fade-up">
      <p class="text-5xl mb-3">${em}</p>
      <p class="text-white font-900 text-2xl mb-1">Skor: ${score}/${quizData.length}</p>
      <p class="text-cyan-200 font-700 text-lg mb-4">${msg}</p>
      <button onclick="resetQuiz()" class="quiz-btn bg-cyan-400 hover:bg-cyan-300 text-cyan-950 font-800 px-6 py-3 rounded-full shadow-lg">🔄 Coba Lagi</button>
    </div>`;
}
function resetQuiz(){ qIdx=0; score=0; renderQuiz(); }
renderQuiz();

// ===== ELEMENT SDK =====
const defaultConfig = {
  app_title: 'Siklus Air',
  subtitle: 'IPAS Kelas 3 SD',
  background_color: '#0c4a6e',
  surface_color: '#ffffff1a',
  text_color: '#ffffff',
  primary_action_color: '#22d3ee',
  secondary_action_color: '#34d399',
  font_family: 'Nunito',
  font_size: 16
};

function applyConfig(c) {
  const t = c.app_title || defaultConfig.app_title;
  const s = c.subtitle || defaultConfig.subtitle;
  document.getElementById('el-title').textContent = `💧 ${t} 💧`;
  document.getElementById('el-subtitle').textContent = s;

  const bg = c.background_color || defaultConfig.background_color;
  const txt = c.text_color || defaultConfig.text_color;
  const pri = c.primary_action_color || defaultConfig.primary_action_color;
  const sec = c.secondary_action_color || defaultConfig.secondary_action_color;
  const font = c.font_family || defaultConfig.font_family;
  const fs = c.font_size || defaultConfig.font_size;

  document.getElementById('app').style.background = `linear-gradient(135deg, ${bg} 0%, ${bg}dd 100%)`;
  document.querySelectorAll('h1,h2,h3,p,span,button').forEach(el => {
    if(el.closest('.step-card') && el.tagName==='P') return;
    el.style.color = el.classList.contains('tab-btn') && el.classList.contains('active-tab') ? '' : '';
  });
  document.getElementById('el-title').style.color = txt;
  document.getElementById('el-subtitle').style.color = pri;
  document.body.style.fontFamily = `${font}, Nunito, sans-serif`;

  const baseSize = fs;
  document.getElementById('el-title').style.fontSize = `${baseSize * 2}px`;
  document.getElementById('el-subtitle').style.fontSize = `${baseSize * 0.9}px`;
}

window.elementSdk.init({
  defaultConfig,
  onConfigChange: async (config) => applyConfig(config),
  mapToCapabilities: (config) => ({
    recolorables: [
      { get:()=>config.background_color||defaultConfig.background_color, set:(v)=>{config.background_color=v;window.elementSdk.setConfig({background_color:v})} },
      { get:()=>config.surface_color||defaultConfig.surface_color, set:(v)=>{config.surface_color=v;window.elementSdk.setConfig({surface_color:v})} },
      { get:()=>config.text_color||defaultConfig.text_color, set:(v)=>{config.text_color=v;window.elementSdk.setConfig({text_color:v})} },
      { get:()=>config.primary_action_color||defaultConfig.primary_action_color, set:(v)=>{config.primary_action_color=v;window.elementSdk.setConfig({primary_action_color:v})} },
      { get:()=>config.secondary_action_color||defaultConfig.secondary_action_color, set:(v)=>{config.secondary_action_color=v;window.elementSdk.setConfig({secondary_action_color:v})} }
    ],
    borderables: [],
    fontEditable: { get:()=>config.font_family||defaultConfig.font_family, set:(v)=>{config.font_family=v;window.elementSdk.setConfig({font_family:v})} },
    fontSizeable: { get:()=>config.font_size||defaultConfig.font_size, set:(v)=>{config.font_size=v;window.elementSdk.setConfig({font_size:v})} }
  }),
  mapToEditPanelValues: (config) => new Map([
    ['app_title', config.app_title || defaultConfig.app_title],
    ['subtitle', config.subtitle || defaultConfig.subtitle]
  ])
});

lucide.createIcons();
</script>
 <script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'9ec758ad80f46cf7',t:'MTc3NjIxODMxOS4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script></body>
</html>
