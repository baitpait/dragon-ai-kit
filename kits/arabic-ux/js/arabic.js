// أدوات النص العربي والهاتف الفلسطيني للواجهة و Node (Dragon · بيت البرمجيات · MIT).
// نفس قواعد App\Support\ArabicText و PalestinianPhone بنسخة PHP.
// ⚠️ التحقق بالواجهة للراحة بس. السيرفر لازم يتحقق كمان.

const DIGITS = { '٠':'0','١':'1','٢':'2','٣':'3','٤':'4','٥':'5','٦':'6','٧':'7','٨':'8','٩':'9',
  '۰':'0','۱':'1','۲':'2','۳':'3','۴':'4','۵':'5','۶':'6','۷':'7','۸':'8','۹':'9','٫':'.','٬':',' };

export function westernDigits(text) {
  return String(text ?? '').replace(/[٠-٩۰-۹٫٬]/g, (c) => DIGITS[c]);
}

export function normalizeArabic(text) {
  return westernDigits(text)
    .replace(/[ؐ-ًؚ-ٰٟۖ-ۭـ]/g, '')
    .replace(/[أإآٱ]/g, 'ا').replace(/[ىئ]/g, 'ي').replace(/ؤ/g, 'و').replace(/ة/g, 'ه')
    .replace(/\s+/g, ' ').trim().toLowerCase();
}

export function normalizePhone(input, { allowIsraeli = false } = {}) {
  let d = westernDigits(input).replace(/[\s\-.()‎‏‪-‮]/g, '');
  if (d.startsWith('+')) d = d.slice(1); else if (d.startsWith('00')) d = d.slice(2);
  if (!/^\d+$/.test(d)) return null;
  let country = '970', national;
  if (d.startsWith('970')) national = d.slice(3);
  else if (allowIsraeli && d.startsWith('972')) { country = '972'; national = d.slice(3); }
  else if (d.startsWith('0')) national = d.slice(1);
  else national = d;
  national = national.replace(/^0+/, '');
  if (national.length !== 9) return null;
  if (country === '970' && !['59', '56'].includes(national.slice(0, 2))) return null;
  if (country === '972' && national[0] !== '5') return null;
  return `+${country}${national}`;
}

/** للخانات: بيحوّل الأرقام العربية وهو بيكتب، بدون ما يحرّك المؤشر. */
export function attachDigitNormalizer(input) {
  input.addEventListener('input', () => {
    const pos = input.selectionStart;
    const v = westernDigits(input.value);
    if (v !== input.value) { input.value = v; input.setSelectionRange?.(pos, pos); }
  });
}
