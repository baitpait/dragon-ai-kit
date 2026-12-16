// node --test kits/arabic-ux/js/
import test from 'node:test';
import assert from 'node:assert/strict';
import { westernDigits, normalizeArabic, normalizePhone } from './arabic.js';

test('أرقام عربية وفارسية', () => {
  assert.equal(westernDigits('١٢٫٥ ۰۹'), '12.5 09');
});
test('الهاتف: كل الأشكال رقم واحد', () => {
  for (const v of ['0590000001', '+970590000001', '00970590000001', '970590000001', '059 000 0001', '059-000-0001', '٠٥٩٠٠٠٠٠٠١', '۰۵۹۰۰۰۰۰۰۱', '‎+970590000001'])
    assert.equal(normalizePhone(v), '+970590000001', v);
});
test('الهاتف: المرفوض', () => {
  for (const v of ['', '059000000', '05900000011', '059abc0001', '022220000', '0520000001', '+972520000001'])
    assert.equal(normalizePhone(v), null, v);
  assert.equal(normalizePhone('+972520000001', { allowIsraeli: true }), '+972520000001');
});
test('البحث بالعربي', () => {
  const pairs = [['أحمد', 'احمد'], ['مدرسة', 'مدرسه'], ['مصطفى', 'مصطفي'], ['مُصْطَفَى', 'مصطفى'], ['مـصـطـفـى', 'مصطفى'], ['آمنة', 'امنه']];
  for (const [a, b] of pairs) assert.equal(normalizeArabic(a), normalizeArabic(b), a);
});
