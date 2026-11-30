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
