# Memorie — the app's website

The site for the Memorie iOS app, published with GitHub Pages at
<https://srinidhi1222.github.io/memorie-privacy/>.

This repository is public because the App Store requires the privacy policy and
the support page to be reachable at public URLs. It holds the site and nothing
else — the app's source is not here.

    index.html          the app's home page          /memorie-privacy/
    privacy.html        the privacy policy           /memorie-privacy/privacy.html
    support.html        support and common questions /memorie-privacy/support.html
    assets/site.css     every style on the site
    assets/shots/       App Store screenshots, resized for the web
    .nojekyll           serve the files as they are, no Jekyll build

Plain HTML and one stylesheet. There is no build step: edit a file and push, and
GitHub Pages serves it within a minute or two.

## Things to know before editing

- **The palette comes from the app**, in `assets/site.css` as CSS variables
  copied from `Theme/ThemeSwatches.swift`. Change them there if the app's theme
  ever moves, so the site and the app stay recognisably the same thing.
- **The header and footer are duplicated** in all three pages. Three files did
  not justify a build step; if a fourth page arrives, reconsider.
- **The screenshots are the App Store ones**, resized to 620px wide and saved as
  JPEG. The originals live in the app repository at
  `MemorieApp/build/upload-6.1-inch/`.
- **The privacy policy is the one Apple has on file.** If what the app does
  changes, this page changes with it, and the dated note at the bottom of
  "Changes to this policy" says what moved.

## URLs registered with Apple

App Store Connect holds a Support URL and a Privacy Policy URL. The support one
has always been `/support.html` and has not moved. The privacy policy used to be
served at the root; it is now at `/privacy.html`, so the Privacy Policy URL in
App Store Connect needs to point there.
