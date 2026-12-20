// Builds the Play Store phone screenshots (1080x1920) from raw device captures.
//   node make-screenshots.js            -> writes html to ./build and prints the Chrome commands
// Render each html with:  chrome --headless=new --screenshot=<out.png> --window-size=1080,1920 <html>
// Raw captures live in ./raw (1200x2000 from the device). Edit SHOTS to change copy.
const fs = require('fs');
const path = require('path');

const raw = path.join(__dirname, 'raw');
const outDir = path.join(__dirname, 'build');
fs.mkdirSync(outDir, { recursive: true });

// x,y are percentages of the cropped screenshot (left/top of the badge).
const SHOTS = [
  {
    file: '01-home.png',
    en: ['Start here: how to use MolBhav', '① Numbers  ② Shortcuts  ③ Top deals  ④ Menu'],
    hi: ['यहाँ से शुरू करें: MolBhav कैसे चलाएँ', '① आँकड़े  ② शॉर्टकट  ③ टॉप सौदे  ④ मेन्यू'],
    mr: ['येथून सुरू करा: MolBhav कसे वापरावे', '① आकडे  ② शॉर्टकट  ③ टॉप डील  ④ मेनू'],
    callouts: [
      { x: 93, y: 26.5, en: "Read today's numbers", hi: 'आज के आँकड़े देखें', mr: 'आजचे आकडे पहा' },
      { x: 85, y: 33.5, en: 'Use quick shortcuts', hi: 'शॉर्टकट इस्तेमाल करें', mr: 'शॉर्टकट वापरा' },
      { x: 57, y: 42.5, en: 'Swipe top opportunities', hi: 'टॉप अवसर स्वाइप करें', mr: 'टॉप संधी स्वाइप करा' },
      { x: 85, y: 90.5, en: 'Markets · Watchlist · Alerts', hi: 'मार्केट · वॉचलिस्ट · अलर्ट', mr: 'मार्केट · वॉचलिस्ट · अलर्ट' },
    ],
  },
  {
    file: '02-compare.png',
    en: ['Compare mandi prices side by side', 'Find the cheapest market for any product'],
    hi: ['मंडी भावों की साथ-साथ तुलना', 'किसी भी उत्पाद का सबसे सस्ता बाज़ार खोजें'],
    mr: ['मंडईच्या भावांची शेजारी तुलना', 'कोणत्याही उत्पादनासाठी सर्वात स्वस्त बाजार शोधा'],
  },
  {
    file: '03-trends.png',
    en: ['See the trend and the best time to buy', '7 days, 30 days, 90 days and 1 year of prices'],
    hi: ['भाव का रुझान और खरीदने का सही समय', '7, 30, 90 दिन और 1 साल का भाव इतिहास'],
    mr: ['भावाचा कल आणि खरेदीची योग्य वेळ', '7, 30, 90 दिवस आणि 1 वर्षाचा भाव इतिहास'],
  },
  {
    file: '04-opportunity.png',
    en: ['Know how much you can save', 'Buy where it is cheapest, transport included'],
    hi: ['जानें कितनी बचत हो सकती है', 'परिवहन जोड़कर सबसे सस्ती जगह से खरीदें'],
    mr: ['किती बचत होईल ते पहा', 'वाहतुकीसह सर्वात स्वस्त ठिकाणाहून खरेदी करा'],
  },
  {
    file: '05-estimator.png',
    en: ['Estimate your delivered cost', 'Add freight and handling in seconds'],
    hi: ['पहुँच लागत का अनुमान लगाएँ', 'माल-भाड़ा और हैंडलिंग सेकंडों में जोड़ें'],
    mr: ['पोहोच खर्चाचा अंदाज घ्या', 'मालवाहतूक आणि हाताळणी सेकंदात जोडा'],
  },
  {
    file: '06-reports.png',
    en: ['Download reports to share', 'Weekly PDF summary or CSV price history'],
    hi: ['रिपोर्ट डाउनलोड कर साझा करें', 'साप्ताहिक PDF सारांश या CSV भाव इतिहास'],
    mr: ['अहवाल डाउनलोड करून शेअर करा', 'साप्ताहिक PDF सारांश किंवा CSV भाव इतिहास'],
  },
];

const LANGS = ['en', 'hi', 'mr'];

function page(shot, lang, n) {
  const [title, sub] = shot[lang];
  // Prefer a per-language capture (raw-new/<name>-<lang>.png) over the shared one.
  const perLang = path.join(__dirname, 'raw-new', shot.file.replace(/\.png$/, '') + '-' + lang + '.png');
  const rawFile = fs.existsSync(perLang) ? perLang : path.join(raw, shot.file);
  const src = 'file:///' + rawFile.replace(/\\/g, '/');
  const callouts = (shot.callouts || [])
    .map(
      (c, i) =>
        `<div class="co" style="left:${c.x}%;top:${c.y}%"><b>${i + 1}</b><span>${c[lang]}</span></div>`,
    )
    .join('');
  return `<!DOCTYPE html><html><head><meta charset="utf-8"><style>
  *{box-sizing:border-box;margin:0}
  body{width:1080px;height:1920px;overflow:hidden;font-family:"Nirmala UI","Segoe UI",Roboto,sans-serif;
    background:linear-gradient(160deg,#0f3d2a 0%,#1b6b46 60%,#26905d 100%);color:#fff;position:relative}
  .head{position:absolute;left:70px;right:70px;top:84px;height:260px}
  .head h1{font-size:68px;line-height:1.14;font-weight:800;letter-spacing:-.5px}
  .head p{font-size:36px;line-height:1.3;margin-top:18px;color:#d6efe0}
  .step{position:absolute;right:64px;top:70px;font-size:30px;font-weight:700;color:#f6a132;opacity:.0}
  .phone{position:absolute;left:90px;top:380px;width:900px;height:1442px;border-radius:64px;background:#0b1f17;
    padding:14px;box-shadow:0 30px 80px rgba(0,0,0,.45)}
  .screen{position:relative;width:100%;height:100%;border-radius:52px;overflow:hidden;background:#f7f7f5}
  .screen img{width:100%;display:block;margin-top:-30px}
  .co{position:absolute;display:flex;align-items:center;gap:10px;background:#f6a132;color:#1b1b1b;border-radius:40px;
    padding:6px 22px 6px 6px;font-size:28px;font-weight:700;box-shadow:0 8px 22px rgba(0,0,0,.3)}
  .co span{display:none}
  .co{padding:0!important;background:none!important;box-shadow:none!important}
  .co b{box-shadow:0 6px 16px rgba(0,0,0,.4);border:4px solid #f6a132;display:inline-flex;width:46px;height:46px;border-radius:50%;background:#1b1b1b;color:#fff;align-items:center;justify-content:center;font-size:28px}
  </style></head><body>
  <div class="head"><h1>${title}</h1><p>${sub}</p></div>
  <div class="phone"><div class="screen"><div style="position:relative;margin-top:-30px"><img src="${src}" style="margin:0 0 0 -4px;width:calc(100% + 8px)">${(shot.masks || []).map(([a,b]) => `<div style="position:absolute;left:0;right:0;top:${a/20}%;height:${(b-a)/20}%;background:#f7f7f5"></div>`).join("")}</div>${callouts}</div></div>
  </body></html>`;
}

const cmds = [];
SHOTS.forEach((shot, i) => {
  for (const lang of LANGS) {
    const name = `${String(i + 1).padStart(2, '0')}-${lang}`;
    const html = path.join(outDir, name + '.html');
    fs.writeFileSync(html, page(shot, lang, i + 1), 'utf8');
    cmds.push([html, path.join(outDir, name + '.png')]);
  }
});
fs.writeFileSync(path.join(outDir, 'jobs.json'), JSON.stringify(cmds));
console.log(cmds.length + ' pages written to ' + outDir);
