# GetFit 450

GetFit 450 ("get fit for 50s") is a gentle 6-week home exercise program for women in their 50s. Sessions build from 5 minutes in week 1 to 15 minutes in week 6, with animated exercise demos, a guided timer with music, daily encouragement, energy check-ins, points, badges and gluten-free snack ideas.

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
