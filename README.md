# Get Boing

Get Boing ("get going") is a 6-week home workout program that puts the bounce back in your day. It works at any fitness level and any energy level: sessions build from 5 minutes of exercise in week 1 to 15 in week 6, adapt to a daily energy check-in, and need only a chair, a wall and some floor space. It has animated exercise demos, a guided timer with music, daily encouragement, points, badges and gluten-free snack ideas.

## How it's built
- Single static page (`index.html`): no build step, no framework.
- Installable as a Progressive Web App (`manifest.webmanifest`, `sw.js`). Works offline after the first visit.
- Progress is saved in the browser on that device (localStorage). No accounts yet.

## Deploying
Hosted on Netlify, connected to this repo. Every push to `main` deploys automatically. `netlify.toml` sets the publish folder and cache headers.

When you change `index.html`, bump `VERSION` in `sw.js` so installed copies pick up the new files.

## Installing on a phone
- iPhone (Safari): Share → Add to Home Screen.
- Android (Chrome): menu → Install app (or Add to Home screen).

## Accounts (Supabase)
Optional sign-in with an emailed link saves progress to Supabase so it follows the person to any device. Without an account (or offline) the app keeps working on that device.

One-time setup in the Supabase dashboard:
1. **SQL Editor → New query**: paste `supabase/schema.sql` and run it. It creates `profiles` and `day_logs` with row-level security, so each person can only read and change their own rows.
2. **Authentication → URL Configuration**: set **Site URL** to the live address (e.g. `https://getboing.netlify.app`) and add the same address with `/**` under **Redirect URLs**. Add your own domain there too when you have one.
3. **Authentication → Emails (SMTP)**: Supabase's built-in email is for testing and has a low hourly limit. Connect your own email provider before launch.

The project URL and publishable key are in `index.html` (`SB_URL`, `SB_KEY`). The publishable key is safe to ship; never put the secret/service-role key in the app.
The Supabase library is self-hosted in `vendor/` so the app still loads offline.

## Voice coach
During a session the phone's built-in voice announces each exercise, the next move, side switches, position changes ("Get down on the floor", "Grab your chair"), halfway and last-exercise milestones, and the finish. Music dips while it speaks. Voice is on by default with an on/off switch in the player. Every exercise is tagged with where it's done (`POS` in `index.html`); breaks before a change of position get an extra 5 seconds. A recorded voice can replace it later by playing clips for the same lines `voiceFor()` produces.

### Recorded voice
The recording script lives in the "Get Boing Voice Script" doc. Each line has a code (G01–G14 plus G06b/G07b, P1–P5, C1–C8, N1–N50 exercise names, X1–X50 exercise lines); the text is in `VL` in `index.html`. To use recordings, put each clip at `voice/<code>.mp3` and list the codes in `voice/manifest.json`. Any line without a clip falls back to the phone's voice.

## Music modes
The player's Music button cycles **Get Boing** (built-in beat) → **My own** (built-in music off; Open Spotify / playlist buttons; voice and beeps play over the person's own music) → **Off**. Set `SPOTIFY_PLAYLIST` in `index.html` to a playlist link to show a "Get Boing playlist" button.

## Editing and building

The app's source is `src/index.html`. The root `index.html` is generated from it so the app also runs on older browsers, such as 2018 smart TVs (Chromium 56):

```
npm install      # once
npm run build    # writes index.html from src/index.html
```

Edit `src/index.html`, run the build, then commit both files.
