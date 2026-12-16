#!/usr/bin/env node
// صور حقيقية للشاشات كدليل بالتقرير (Dragon · بيت البرمجيات · MIT).
//
// بيصوّر كل صفحة على موبايل وكمبيوتر، وبيفحص تلقائيًا:
//   - أخطاء الـ console والطلبات الفاشلة
//   - الصفحة أعرض من الشاشة (سكرول أفقي)
//   - مفاتيح ترجمة ظاهرة (مثل validation.required)
//   - اتجاه الصفحة ولغتها (dir و lang)
//
// الاستعمال (من مجلد المشروع):
//   node ~/dragon-ai-kit/tools/screenshots.mjs http://127.0.0.1:8000 / /login /orders
//   خيارات:
//     --locale ar            لغة المتصفح (الافتراضي ar)
//     --state auth.json      جلسة دخول محفوظة (بيعملها الإنسان، ما بنكتب كلمات سر)
//     --out <مجلد>           الافتراضي ~/dragon-reports/<المشروع>/screenshots/<التاريخ>
//     --allow-host <اسم>     لموقع تجريبي مش محلي (staging). الموقع الحقيقي ممنوع.
//
// قراءة بس: بيفتح الصفحات ويصوّرها، وما بيضغط أزرار ولا بيعبّي نماذج.
// بدّه Playwright. إذا مش مركّب، تركيبه بموافقة صاحب الجهاز:
//   npm i -D playwright && npx playwright install chromium

import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { createRequire } from 'node:module';
import { execSync } from 'node:child_process';

const args = process.argv.slice(2);
const opt = { locale: 'ar', state: null, out: null, allow: [] };
const pos = [];
for (let i = 0; i < args.length; i++) {
  const a = args[i];
  if (a === '--locale') opt.locale = args[++i];
  else if (a === '--state') opt.state = args[++i];
  else if (a === '--out') opt.out = args[++i];
  else if (a === '--allow-host') opt.allow.push(args[++i]);
  else if (a === '-h' || a === '--help') { usage(0); }
  else pos.push(a);
}

function usage(code) {
  console.log('الاستعمال: node tools/screenshots.mjs <رابط-الأساس> [مسار ...] [--locale ar] [--state auth.json] [--out مجلد] [--allow-host اسم]');
  process.exit(code);
}

if (!pos.length) usage(1);
let base;
try { base = new URL(pos[0]); } catch { console.error('⛔ رابط الأساس مش صحيح:', pos[0]); process.exit(1); }
const paths = pos.length > 1 ? pos.slice(1) : ['/'];

// الأمان: محلي أو تجريبي بس
export function hostAllowed(host, allow = []) {
  const h = host.toLowerCase();
  if (['localhost', '127.0.0.1', '[::1]', '::1'].includes(h)) return true;
  if (h.endsWith('.localhost') || h.endsWith('.test')) return true;
  return allow.map((x) => x.toLowerCase()).includes(h) && /(^|[.-])(staging|stage|dev|test|qa|sandbox|preview)([.-]|$)/.test(h);
}
if (!hostAllowed(base.hostname, opt.allow)) {
  console.error(`⛔ «${base.hostname}» مش محلي ولا تجريبي. الصور بتنعمل على نسخة محلية أو staging بس.`);
  console.error('   لموقع تجريبي: --allow-host <الاسم>، والاسم لازم يحتوي staging أو dev أو test أو qa أو sandbox أو preview.');
  process.exit(1);
}

async function loadPlaywright() {
  try { return await import('playwright'); } catch {}
  try {
    const root = execSync('npm root -g', { stdio: ['ignore', 'pipe', 'ignore'] }).toString().trim();
    return createRequire(path.join(root, 'noop.js'))('playwright');
  } catch {}
  console.error('⛔ Playwright مش مركّب. تركيبه بموافقة صاحب الجهاز:');
  console.error('   npm i -D playwright && npx playwright install chromium');
  process.exit(2);
}

const project = path.basename(process.cwd());
const day = new Date().toISOString().slice(0, 10);
const outDir = opt.out || path.join(process.env.DRAGON_REPORTS || path.join(os.homedir(), 'dragon-reports'), project, 'screenshots', day);
fs.mkdirSync(outDir, { recursive: true });

const VIEWPORTS = [
  { name: 'mobile', width: 390, height: 844, isMobile: true, hasTouch: true, deviceScaleFactor: 2 },
  { name: 'desktop', width: 1440, height: 900, isMobile: false, hasTouch: false, deviceScaleFactor: 1 },
];
const KEY_RE = /\b(?:validation|messages|auth|passwords|pagination)\.[a-z_]+(?:\.[a-z_]+)*\b/g;

const { chromium } = await loadPlaywright();
const browser = await chromium.launch();
const rows = [];
let problems = 0;

for (const vp of VIEWPORTS) {
  const context = await browser.newContext({
    viewport: { width: vp.width, height: vp.height }, isMobile: vp.isMobile, hasTouch: vp.hasTouch,
    deviceScaleFactor: vp.deviceScaleFactor, locale: opt.locale, timezoneId: 'Asia/Hebron',
    ...(opt.state ? { storageState: opt.state } : {}),
  });
  for (const p of paths) {
    const page = await context.newPage();
    const consoleErrors = []; const failed = [];
    page.on('console', (m) => { if (m.type() === 'error') consoleErrors.push(m.text().slice(0, 200)); });
    page.on('pageerror', (e) => consoleErrors.push(String(e).slice(0, 200)));
    page.on('requestfailed', (r) => failed.push(`${r.method()} ${r.url().slice(0, 120)}`));
    page.on('response', (r) => { if (r.status() >= 400) failed.push(`${r.status()} ${r.url().slice(0, 120)}`); });
    const url = new URL(p, base).toString();
    let status = 0; let err = '';
    try { const res = await page.goto(url, { waitUntil: 'networkidle', timeout: 30000 }); status = res ? res.status() : 0; }
    catch (e) { err = String(e).split('\n')[0]; }
    const slug = (p.replace(/[^a-zA-Z0-9]+/g, '-').replace(/^-|-$/g, '') || 'home');
    const file = `${slug}-${vp.name}.png`;
    let info = { dir: '', lang: '', overflow: false, keys: [] };
    if (!err) {
      await page.screenshot({ path: path.join(outDir, file), fullPage: true });
      info = await page.evaluate((src) => {
        const re = new RegExp(src, 'g');
        const text = document.body ? document.body.innerText : '';
        return {
          dir: document.documentElement.getAttribute('dir') || getComputedStyle(document.documentElement).direction,
          lang: document.documentElement.getAttribute('lang') || '',
          overflow: document.documentElement.scrollWidth > window.innerWidth + 1,
          keys: [...new Set(text.match(re) || [])].slice(0, 10),
        };
      }, KEY_RE.source);
    }
    const notes = [];
    if (err) notes.push(`ما انفتحت: ${err}`);
    if (status >= 400) notes.push(`الصفحة رجّعت ${status}`);
    if (info.overflow) notes.push('أعرض من الشاشة (سكرول أفقي)');
    if (info.keys.length) notes.push(`مفاتيح ترجمة ظاهرة: ${info.keys.join('، ')}`);
    if (opt.locale.startsWith('ar') && !err && info.dir !== 'rtl') notes.push(`الاتجاه ${info.dir || 'مش محدد'} مش rtl`);
    if (consoleErrors.length) notes.push(`أخطاء console: ${consoleErrors.length}`);
    if (failed.length) notes.push(`طلبات فاشلة: ${failed.length}`);
    problems += notes.length;
    rows.push({ path: p, vp: vp.name, file: err ? '' : file, status, notes, consoleErrors, failed });
    await page.close();
  }
  await context.close();
}
await browser.close();

const md = [`# صور الشاشات · ${project} · ${day}`, '', `- الأساس: ${base.origin} · اللغة: ${opt.locale} · المنطقة الزمنية: Asia/Hebron`, '- الدليل: ✔️ شفته (صورة حقيقية)', '',
  '| الصفحة | الشاشة | الصورة | الحالة | ملاحظات |', '| --- | --- | --- | --- | --- |'];
for (const r of rows) md.push(`| \`${r.path}\` | ${r.vp === 'mobile' ? 'موبايل 390' : 'كمبيوتر 1440'} | ${r.file ? `[${r.file}](${r.file})` : '—'} | ${r.status || '—'} | ${r.notes.join('<br>') || '✅'} |`);
const details = rows.filter((r) => r.consoleErrors.length || r.failed.length);
if (details.length) {
  md.push('', '## التفاصيل');
  for (const r of details) {
    md.push('', `### \`${r.path}\` · ${r.vp}`);
    for (const e of r.consoleErrors.slice(0, 10)) md.push(`- console: ${e}`);
    for (const f of r.failed.slice(0, 10)) md.push(`- طلب: ${f}`);
  }
}
md.push('', '> الفحص التلقائي بيلاقي جزء من المشاكل بس. لازم حدا يطّلع على الصور: الاتجاه، والأيقونات، والنص المقصوص، والأرقام جوا العربي.');
fs.writeFileSync(path.join(outDir, 'index.md'), md.join('\n') + '\n');
console.log(`✅ الصور: ${rows.length}، بـ ${outDir}`);
console.log(problems ? `⚠️ الملاحظات: ${problems}. شوف index.md` : '✅ ما في ملاحظات تلقائية.');
