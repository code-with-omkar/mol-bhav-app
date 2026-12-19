// Renders build/*.html to PNG with Chrome headless. Usage: node render.js [prefix]  (e.g. "01" for Home only)
const { execFileSync } = require('child_process');
const fs = require('fs'); const path = require('path');
const chrome = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const jobs = JSON.parse(fs.readFileSync(path.join(__dirname, 'build', 'jobs.json'), 'utf8'));
const prefix = process.argv[2] || '';
for (const [html, png] of jobs) {
  if (prefix && !path.basename(html).startsWith(prefix)) continue;
  try {
    execFileSync(chrome, ['--headless=new', '--disable-gpu', '--hide-scrollbars', '--screenshot=' + png, '--window-size=1080,1920', 'file:///' + html.split('\\').join('/')], { stdio: 'ignore', timeout: 60000 });
    console.log('ok', path.basename(png));
  } catch (e) { console.log('fail', path.basename(png)); }
}
