# Memorie — the app's website

The site for the Memorie iOS app, published at <https://www.sibutility.com>.

This repository is public because the App Store requires the privacy policy and
the support page to be reachable at public URLs. It holds the site and nothing
else — the app's source is not here.

    index.html          the app's home page          /
    privacy.html        the privacy policy           /privacy
    support.html        support and common questions /support
    assets/site.css     every style on the site
    assets/shots/       App Store screenshots, resized for the web
    _headers            response headers, read by Cloudflare Pages
    .nojekyll           serve the files as they are, no Jekyll build

Cloudflare Pages serves .html files without the extension and 308-redirects
the long form, so /privacy.html lands on /privacy. The links in the pages keep
the .html so the same files still work on GitHub Pages; the canonical tags
point at the short form, which is what visitors actually get.

Plain HTML and one stylesheet, no build step.

## Deploying

    npx wrangler pages deploy . --project-name=memorie --branch=main

Cloudflare account `Reddysrinidhi70@gmail.com's Account`, project `memorie`,
which also answers at <https://memorie-1da.pages.dev>. Deployment is a direct
upload from this folder rather than a push-to-deploy hook, so a commit does not
publish anything on its own — run the command.

GitHub Pages still serves the same files at
<https://srinidhi1222.github.io/memorie-privacy/>, deliberately, until the URLs
registered with Apple have moved.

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

App Store Connect holds a Support URL and a Privacy Policy URL, and the app
itself carries both in `Models/AppLinks.swift`. All four still point at the
github.io addresses, where the policy used to sit at the root. They should
become:

    Privacy Policy URL   https://www.sibutility.com/privacy
    Support URL          https://www.sibutility.com/support

Both can be changed in App Store Connect without a new build. The two in the
app need a release.
