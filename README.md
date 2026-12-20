# Kikosi Kazi UVCCM CIVE

Tovuti tuli (HTML + JS) inayotumia Supabase kuhifadhi taarifa. Haina build step, hivyo Vercel inaihost moja kwa moja.

## Hatua za kuweka

### 1. Supabase
1. Unda project mpya kwenye https://supabase.com
2. Nenda **SQL Editor**, bandika yote kutoka `supabase.sql`, bonyeza **Run**.
3. Nenda **Project Settings -> API**, nakili **Project URL** na **anon public key**.

### 2. Config
Fungua `config.js` na weka thamani mbili ulizonakili.

### 3. Vercel
- Kwa GitHub: weka folda hii kwenye repo, kisha Vercel -> **Add New Project** -> chagua repo. Framework Preset: **Other**. Deploy.
- Kwa CLI: `npm i -g vercel` kisha `vercel --prod` ndani ya folda hii.

### 4. Kuchukua taarifa
Supabase -> **Table Editor -> entries** -> **Export to CSV** (au fanya query ya SQL).

## Database iliyokwisha kuundwa
Kama ulishaendesha `supabase.sql` ya zamani, endesha `supabase_update.sql` (inaondoa muda wa mwisho, inabadilisha idadi ya majina kuwa 11, na kufuta taarifa za zamani).

## Faragha
Mtu yeyote mwenye kiungo cha tovuti anaweza kuona majina na namba za simu zilizojazwa, na kuhariri au kufuta za wengine (hakuna kuingia/login). Kama mnataka kuzuia hilo, ongeza Supabase Auth au nambari ya siri ya kikundi.
