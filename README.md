# sibutility.com

The SIBUtility website, published at <https://www.sibutility.com>.

Plain HTML and one stylesheet, no build step.

    index.html              the company page               /
    memorie/index.html      Memorie                        /memorie/
    memorie/privacy.html    Memorie's privacy policy       /memorie/privacy
    memorie/support.html    Memorie's support              /memorie/support
    memorie/shots/          its App Store screenshots, resized for the web
    assets/site.css         every style on the site
    _headers                response headers
    _redirects              the old root-level policy and support URLs
    deploy.sh               stamp the assets and publish
    .nojekyll               serve the files as they are, no Jekyll build

The repository is still called `memorie-privacy`, from when it held two
markdown files to satisfy the App Store's requirement for a public policy and
support page. Renaming it would break the GitHub Pages address those two URLs
still point at, so it waits until Apple's records have moved.

## Adding an app

Copy `memorie/` to `<app>/`, change the contents, and add two things: a card in
the `products` section of `index.html`, and a link in the product bar. Nothing
else moves — that is the whole reason the site is shaped this way with one app
in it.

Every app gets its own privacy policy and support page. Apple wants a policy
per app, and one shared page would have to describe all of them at once and get
worse with each one.

## Deploying

    ./deploy.sh

Cloudflare account `Reddysrinidhi70@gmail.com's Account`, project `memorie`,
which also answers at <https://memorie-1da.pages.dev>. A direct upload, not a
push-to-deploy hook, so a commit publishes nothing on its own — run the script.

**Deploy with the script, not with `wrangler pages deploy .`**, which skips the
only step that isn't a copy. The script stamps every stylesheet and screenshot
reference with a hash of that file's contents, so a changed file is a changed
URL. Without it the HTML revalidates on every request while the assets do not,
and a visitor gets today's markup styled by yesterday's CSS — which is exactly
what happened the first time the screenshot grid shipped.

GitHub Pages still serves these files at
<https://srinidhi1222.github.io/memorie-privacy/>, deliberately, until the URLs
registered with Apple have moved. Note that its paths differ: it serves
`/memorie/privacy.html`, not `/memorie/privacy`, and it ignores `_redirects`.

## Things to know before editing

- **The palette comes from the app**, in `assets/site.css` as CSS variables
  copied from `Theme/ThemeSwatches.swift`.
- **The header and footer are duplicated** in all four pages. Four files did not
  justify a build step; at the second app, reconsider.
- **Pages serves .html without the extension** and 308-redirects the long form.
  The links in the pages keep the `.html` so the same files still work on GitHub
  Pages; the canonical tags use the short form, which is what visitors get.
- **The privacy policy is the one Apple has on file.** If what an app does
  changes, its page changes with it, and the dated note at the bottom of
  "Changes to this policy" says what moved.

## URLs registered with Apple

App Store Connect holds a Support URL and a Privacy Policy URL for Memorie, and
the app carries both in `Models/AppLinks.swift`. The app's copies now point at
the addresses below. App Store Connect still has the old github.io ones, which
can be changed without a new build:

    Privacy Policy URL   https://www.sibutility.com/memorie/privacy
    Support URL          https://www.sibutility.com/memorie/support

`_redirects` sends the earlier root-level `/privacy` and `/support` to these, so
anything already written down keeps working.
