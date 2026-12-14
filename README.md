# TechNova Solutions — Linux User & Group Administration

مشروع تدريبي لإعداد **5 حسابات اختبارية** ومجموعات الأقسام الأربعة على Ubuntu، مع مجلدات مشتركة بصلاحيات Linux مناسبة وتوثيق عربي للسكربت واختباراته.

> السكربت لا ينشئ كلمات مرور ولا ينفّذ نفسه تلقائيًا. راجعه أولًا، ثم شغّله يدويًا على Ubuntu تجريبي بصلاحيات `sudo`. لا تشغّله على جهاز إنتاج دون مراجعة سياسة الحسابات والصلاحيات.

## الحسابات التجريبية

| القسم | المجموعة | الحسابات |
|---|---|---|
| تقنية المعلومات | `it` | `technova_it01`, `technova_it02` |
| الموارد البشرية | `hr` | `technova_hr01` |
| المالية | `finance` | `technova_finance01` |
| التسويق | `marketing` | `technova_marketing01` |

المجموعة الأساسية للحسابات هي `employees`، وتضاف مجموعة القسم كمجموعة تكميلية؛ بذلك تُستخدم المجموعة القسمية للوصول إلى مجلد القسم. الأسماء أمثلة تعليمية وليست أسماء موظفين فعلية.

## الملفات

- `scripts/setup_users_groups.sh` — إعداد المجموعات والحسابات وعضوية الأقسام ومجلدات المشاركة.
- `docs/IMPLEMENTATION_AR.md` — شرح الأوامر والصلاحيات، خطوات التشغيل والتحقق، ومقارنة بنهج أكثر تقييدًا.
- `docs/TESTING_AR.md` — قائمة تحقق عملية لتجربة السكربت واختبار صلاحيات القراءة والكتابة.

## التشغيل على Ubuntu تجريبي

```bash
git clone <repository-url>
cd technova-linux-admin
bash -n scripts/setup_users_groups.sh
sudo ./scripts/setup_users_groups.sh
```

المسار الافتراضي للمجلدات هو `/srv/technova`. يمكن تغييره عند التشغيل، مثلًا:

```bash
sudo COMPANY_ROOT=/opt/technova ./scripts/setup_users_groups.sh
```

بعدها عيّني كلمات المرور تفاعليًا لكل حساب مطلوب باستخدام `sudo passwd USERNAME`. لا تُخزّنيها في Git أو في السكربت.

## التحقق

```bash
getent group employees it hr finance marketing
id technova_it01
id technova_it02
id technova_hr01
id technova_finance01
id technova_marketing01
ls -ld /srv/technova/*
```

## حدود هذا التسليم

يركز هذا المستودع على إدارة المستخدمين والمجموعات والصلاحيات الواردة في طلبك. ملف التكليف المرفق يشمل أيضًا إدارة الملفات والنسخ الاحتياطي ومراقبة النظام والتوثيق العملي المصوّر؛ هذه العناصر ليست مُنفذة في هذا الجزء.
