# Street Racer (mobile + APK)
Game by Darshan Sanoop. `www/` is the whole game (HTML + PWA files).

## Option A – build the APK yourself (Mac/Linux/WSL/Git Bash)
Install Node 18+, JDK 17 and Android Studio (for the SDK), then:
    ./build-apk.sh
Output: `StreetRacer.apk`. Copy it to your phone, open it, and allow "install unknown apps".
(Prefer the IDE? run `npm install && npx cap add android && npx cap open android`.)

## Option B – no Android tools (PWABuilder)
1. Run `curl -L -o www/three.min.js https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js`
2. Upload the `www/` folder to any HTTPS static host (Netlify Drop, GitHub Pages, Vercel).
3. Paste the URL into pwabuilder.com → Package for stores → Android → download.

## Option C – just install as an app
Open the hosted URL in Chrome (Android) or Safari (iPhone) → Add to Home Screen. Works fullscreen and offline.

## What changed for mobile
- Rotate-to-landscape prompt, pause button, auto-pause when the app is backgrounded
- Bigger touch targets, pressed-state on pedals, smaller HUD on short screens
- Vibration on crashes, no long-press/zoom/overscroll, safe-area (notch) support
- Lower render resolution cap on phones for smoother frame rate
- Manifest + service worker (offline), three.js loaded locally with CDN fallback
