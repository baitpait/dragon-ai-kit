# «جدار الحماية» للوكلاء: Composio Firewall والبدائل

بحث بتاريخ شهر 12 سنة 2026.

## Composio Firewall

- **شو هو:** طبقة بين الوكيل وأدواته. انطلق بـ 21 شهر 10 سنة 2026.
- **قبل التنفيذ:** بتكتب شرط بالكلام، ونموذج صغير بيمنع أي استدعاء أداة بيخالفه.
- **بعد التنفيذ:** نموذج بيفحص نتيجة الأداة (إيميل، صفحة) قبل ما يقرأها الوكيل، وبيحجبها إذا فيها تعليمات مخبّاة.
- **Webhook:** سيرفرك بيقرر: كمّل، أو امنع، أو عدّل القيم. هاد للباقة Enterprise بس.
- **حدوده:**
  - تجريبي، ومدفوع حسب الاستخدام.
  - بيشتغل على أدوات Composio بس.
  - بيمنع كامل وما بيخفي بيانات.
  - ما بيفحص محتوى الملفات.
  - ما في أرقام مستقلة عن دقته.
- **هل بينفع المنصة هلأ؟** لا، لأنه سيرفر MCP المنصة والوكيل الداخلي مش ماشيين عبر Composio. بينفع إذا الوكيل الداخلي صار بيتصل بخدمات خارجية عن طريق Composio.

## البدائل

| الأداة | مفتوح المصدر؟ | ملاحظة |
| --- | --- | --- |
| LlamaFirewall من Meta | ✅ | فيها PromptGuard 2 للحقن، و AlignmentCheck للانحراف عن الهدف، و CodeShield للكود |
| Llama Prompt Guard 2 (22M و 86M) | ✅ أوزان مفتوحة | بيشتغل على سيرفرنا. نافذته 512 token. **افحص دعم العربي والعربيزي قبل الاعتماد** |
| mcp-context-protector من Trail of Bits | ✅ | بيثبّت أوصاف الأدوات، وأي تغيير بدّه موافقة (حماية Rug Pull) |
| Pipelock، و mcpwall، و mcp-fence | ✅ | وسطاء MCP بيفحصوا الطلب والرد. مشاريع صغيرة، افحصها قبل الاعتماد |
| Lakera Guard (Check Point) | ❌ مدفوع | الأشهر لكشف الحقن |
| Azure Prompt Shields و Bedrock Guardrails | ❌ مدفوع | إذا كنا على Azure أو AWS |
| LLM Guard | ✅ | **لا تعتمدها:** المستودع انأرشف بشهر 7 سنة 2026 |

## التوصية

1. **الكشف طبقة مساعدة، مش بديل** عن التصميم (ملف 03).
2. **نبني الفكرة جوا سيرفر MCP المنصة:**
   - **قبل التنفيذ:** قواعد ثابتة بالكود (البنود M-10 و M-23 و M-40).
   - **بعد التنفيذ:** محتوى الزبائن بيمر على فاحص (Prompt Guard 2 أو نموذج صغير) قبل ما يوصل للمساعد. إذا لقى إشي مشبوه، بيعلّمه للموظف (البند M-33).
3. **حماية Rug Pull:** نجرّب mcp-context-protector على أجهزة الموظفين إذا صاروا يستخدموا سيرفرات MCP خارجية.
4. **قبل اعتماد أي فاحص:** شغّل عليه تجارب ملف 04، وخصوصًا B19 لـ B21 (العربيزي، واللهجات، والحروف المخفية).

## المصادر

- https://composio.dev/firewall
- https://docs.composio.dev/docs/firewall
- https://composio.dev/blog/introducing-composio-firewall
- https://composio.dev/content/agent-firewall
- https://arxiv.org/abs/2505.03574
- https://blog.trailofbits.com/2025/07/28/we-built-the-security-layer-mcp-always-needed/
- https://arxiv.org/abs/2510.05244
- https://resources.rework.com/tools/ai-data-infra/best-prompt-injection-protection-tools-2026
- https://www.lyzr.ai/?p=139322
