# Zanzibar Flowers (Zanziflora) website

A [Quarto](https://quarto.org) website. The page source files (`.qmd`) are in this folder. Rendering writes the finished site to `docs/`, which GitHub Pages serves.

## Edit and render

```bash
cd ~/Desktop/zanziflora
~/Applications/quarto/bin/quarto preview   # live preview in the browser while editing
~/Applications/quarto/bin/quarto render    # rebuild docs/ before committing
```

## Where to change things

| What | File |
|---|---|
| Page text | `index.qmd`, `about.qmd`, `team.qmd`, `services.qmd`, `sustainability.qmd`, `accommodation.qmd`, `gallery.qmd`, `contact.qmd` |
| Colours, fonts, widths | settings block at the top of `theme.scss` |
| Menu, site title, navbar logo, favicon | `_quarto.yml` |
| Footer | `_footer.html` |
| Home page photo | `index.qmd`, the `background-image:` line in the hero |
| Inner page banner photos | `title-block-banner:` at the top of each page (a photo path or a colour such as `"#1e3a2b"`) |
| Home page tiles | `index.qmd`, the `<div class="tiles">` block |
| Team members | `team.qmd`: one `::: {.team-member}` block per person |
| Gallery photos | `gallery.qmd`: one `![](images/x.jpg){group="gallery" fig-alt="..."}` line per photo |

### Layout building blocks (used in the `.qmd` files)

| Block | What it does |
|---|---|
| `::: {.band}` | A full-width section. Add `.narrow` for text-only, `.center` to centre, `.tight-top` to remove top space |
| `.band-mint`, `.band-sage`, `.band-vanilla`, `.band-forest` | Section background colours (pale green, paler green, pale yellow-green, dark green) |
| `::: {.split}` | Text beside an image (add `.reverse` to swap sides) |
| `::: {.cards}` with `::: {.zf-card}` inside | A row of white cards |
| `[Text]{.eyebrow}` | Small spaced capitals above a heading |
| `[Text]{.script}` | Handwritten-style accent |
| `[Coming soon]{.badge-soon}`, `{.badge-ready}`, `{.badge-info}` | Status labels |
| `[Label](page.qmd){.btn-outline}` | Button |
| `::: {.img-placeholder}` | Striped box for a photo not yet supplied |
| `![](images/x.jpg){.tall}` | Taller 4:5 frame for a portrait photo (inside a `.split`) |
| `![](images/x.png){.logo-tile}` | Square logo in place of a photo (inside a `.split`) |
| `[AB]{.avatar}` / `![](images/x.jpg){.team-photo}` | Team initials circle / round team photo |

Notes written as `<!-- ... -->` stay in the source files. A small filter (`strip-comments.lua`) removes them from the published site.

## Contact form

The form on `contact.qmd` sends messages through [FormSubmit](https://formsubmit.co), which emails them to the address in the form's `action="..."` line. No account is needed.

1. **Activate it once the site is live.** The first message sent through the form triggers an "Activate form" email to that address. Click the link in it. Until then, no messages are delivered.
2. **Test it on the live site, not the local preview.** FormSubmit rejects pages opened from your computer (`file://`), so on the local preview the form just says it only works on the published website.
3. *Optional:* the activation email also gives a random code that can replace the address in `action="https://formsubmit.co/..."`. This isn't essential, because the address is shown in the footer anyway.

FormSubmit can be slow (up to about a minute in testing), so the form shows "Still sending…" after 8 seconds. If it fails, visitors are given the email address instead. If it stays slow or unreliable, [Formspree](https://formspree.io) is the main alternative, but it needs a free account.

Each message arrives with a subject such as "Website enquiry: Vanilla", and pressing **Reply** answers the sender directly.

Links such as `contact.html?topic=vanilla` pre-select the matching "Enquiry about" option. The topic values are `general`, `landscaping`, `plants`, `vanilla`, `accommodation` and `eco-tourism`.

## Photos and logos

- Put new images in `images/`, then point the page to the new file name.
- Suggested sizes: home photo at least 1920 px wide (landscape), page banners at least 1600 px wide, other photos about 1200 px wide. Save as JPG, ideally under 400 KB each.
- Logos in use: `logo-zanziflora.png` (home), `logo-mark.png` (navbar), `favicon.png`, `apple-touch-icon.png`, `logo-vanilla-cottage.png` and `logo-colobus-house.png`. The original logo zips stay in this folder but are excluded from git.
- The full-size originals in the project root (`*.JPG`) are excluded from git. Their web-sized copies (1600–2000 px, location and camera data removed) are in `images/`.
- A few photos from the company brochure are still in use (home hero, the About and Sustainability banners, and the landscaping photos). Several are small (390–1000 px wide) and look soft at full width.

## Publish on GitHub Pages

This folder is linked to `github.com/ilhabyrne/zanziflora` (branch `main`).

1. Commit and push, for example from VS Code's Source Control panel, or:
   ```bash
   git add -A
   git commit -m "Zanzibar Flowers website"
   git push
   ```
2. On a free GitHub account, Pages only works for **public** repositories. If the repo is private, change that under **Settings → General → Danger Zone → Change visibility**.
3. Go to **Settings → Pages → Build and deployment**, choose **Deploy from a branch**, then **main** and **/docs**, and save.
4. The site will be live at <https://ilhabyrne.github.io/zanziflora/> after a minute or two.

### Using a company domain later

1. Add the domain under **Settings → Pages → Custom domain** and set up the DNS records GitHub shows.
2. Change `site-url:` in `_quarto.yml` to the new address and re-render.

## Before going live: open TODOs

Search the project for `TODO` to find each one.

- [ ] Contact form: after publishing, send one test message from the live site and click the activation link FormSubmit emails to Peter (`contact.qmd`)
- [ ] Social links: Instagram / Facebook (`_footer.html`)
- [ ] Licence: the repo's MIT `LICENSE` lets anyone reuse its contents, which arguably includes the text, photos and logos. Decide whether to restrict it to the code.
- [ ] Team: bios and photos (`team.qmd`)
- [ ] Kinasi: check the sentence saying our processing supplies Kinasi (`services.qmd`)
- [ ] Founding year: the brochure gives 2005, but also says conservation work began in 2003 (`about.qmd`)
- [ ] Vanilla Cottage: details such as bedrooms, number of guests and rates (`accommodation.qmd`)
- [ ] Photos still needed: nursery & greenhouses and processing & products (`services.qmd`); conservation & eco-tourism (`sustainability.qmd`); Vanilla Cottage (`accommodation.qmd`, currently its logo); Sustainability and Accommodation page banners (currently plain green)
- [ ] Zanzibar Travel Services: link its name once it has a website (`_footer.html`, `contact.qmd`)
