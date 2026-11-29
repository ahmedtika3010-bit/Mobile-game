# Web test link (Cloudflare Pages + Render)

Purpose: send people a link to play in the browser, with nothing to install,
while the game is being tested. This is a **test setup**, not the store launch.

## Pieces
- **Web app**: the Flutter web build, hosted free on Cloudflare Pages
  (static files, no card, commercial use allowed). Built with the server's
  address and invite-code sign-in.
- **Game server**: Render free web service (see `deploy-render.md`). Pages
  cannot run the game rooms; they need an always-on server with WebSockets.
- **Database**: Neon free Postgres.

## Steps
1. Pick the Pages project name first, e.g. `sahra-test`. The address will be
   `https://sahra-test.pages.dev` (if the name is free).
2. Render: set `WEB_ORIGINS` to that address (comma-separated if several).
   Without it the browser blocks the app's calls to the server.
3. Build the zip with the server address:
   `apps/mobile/scripts/build-web-test.sh https://<service>.onrender.com`
   → `apps/mobile/dist/sahra-web.zip`.
4. Cloudflare dashboard → Workers & Pages → Create → Pages → Upload assets →
   project name `sahra-test` → upload the zip → Deploy.
5. Updates: build again and upload a new deployment to the same project.

## What players should know
- Sign-in is with the invite code (`CLOSED_TEST_CODE` on Render). The browser
  keeps a random device key; clearing the site's data or using another
  browser makes a new account.
- The free Render server sleeps after ~15 minutes with nobody playing; the
  first visit afterwards waits about a minute.
- Sound needs one tap first (browsers block autoplay). Phones work best in
  Chrome or Safari, added to the home screen.
