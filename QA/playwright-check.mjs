// فحص صفحات موقع: بتفتح؟ فيها أخطاء؟ بتصوّر؟
// التشغيل: node QA/playwright-check.mjs https://example.com https://example.com/about
// المتطلب: npm install playwright && npx playwright install chromium

import { chromium } from 'playwright';
import { mkdirSync, writeFileSync } from 'node:fs';

const urls = process.argv.slice(2);
if (urls.length === 0) {
  console.error('اكتب لينك واحد على الأقل: node QA/playwright-check.mjs https://example.com');
  process.exit(1);
}

const OUT = 'output/qa';
mkdirSync(OUT, { recursive: true });

const browser = await chromium.launch();
const results = [];

for (const [i, url] of urls.entries()) {
  const page = await browser.newPage({ viewport: { width: 1440, height: 900 } });
  const errors = [];
  page.on('pageerror', (e) => errors.push('JS: ' + e.message));
  page.on('requestfailed', (r) => errors.push('طلب فشل: ' + r.url()));

  let status = 0, title = '', ok = false;
  try {
    const res = await page.goto(url, { waitUntil: 'networkidle', timeout: 45000 });
    status = res ? res.status() : 0;
    title = await page.title();
    ok = status >= 200 && status < 400;
  } catch (e) {
    errors.push('فشل التحميل: ' + e.message);
  }

  const shot = `${OUT}/page-${i + 1}.png`;
  await page.screenshot({ path: shot, fullPage: true }).catch(() => {});
  results.push({ url, status, title, ok, screenshot: shot, errors });
  await page.close();
}

await browser.close();
writeFileSync(`${OUT}/report.json`, JSON.stringify(results, null, 2));

console.log('\n===== نتيجة الفحص =====');
for (const r of results) {
  console.log(`\n${r.ok ? '✅' : '❌'} ${r.url}`);
  console.log(`   الحالة: ${r.status} | العنوان: ${r.title || '(فاضي)'}`);
  console.log(`   الصورة: ${r.screenshot}`);
  if (r.errors.length) {
    console.log('   مشاكل:');
    for (const e of r.errors.slice(0, 8)) console.log('   - ' + e);
  }
}
console.log(`\nالتقرير الكامل: ${OUT}/report.json`);
