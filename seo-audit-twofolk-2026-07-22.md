# SEO Audit — twofolk.com.au

**Site:** https://twofolk.com.au/ (Two Folk — wedding photography & videography)
**Audit date:** 22 July 2026
**Audit type:** External / competitive search-presence audit (no site access or analytics provided)

---

## 1. Methodology & scope (read this first)

This audit was run in a locked-down environment with **no outbound web access**. Every direct request to the open web is blocked at the network layer — I verified this is not specific to the target (requests to `example.com`, `google.com`, and `search.google.com` were all refused with the same `403` egress-policy denial), so it is not a sign the site is down.

What that means for this report:

- **I could not crawl the site.** No page HTML, HTTP headers, redirects, `robots.txt`, `sitemap.xml`, or rendered DOM were retrieved.
- **I could not run rendering/measurement tools** — PageSpeed Insights, Lighthouse, Rich Results Test, or a JavaScript-rendering crawler (Screaming Frog).
- **What I *could* use** is web search (a first-party tool that works in this environment). That reliably reveals how the site is represented in the search index, its brand/entity footprint, its directory citations, and the competitive SERPs.

Because of this, every finding below is tagged with a **confidence level**:

- **[Confirmed]** — directly evidenced by search-index data.
- **[Strong inference]** — consistent, repeated signals point to it, but a crawl/GSC check would confirm the specifics.
- **[Verify]** — a standard audit item I *could not* check here. It is listed as an actionable checklist item, **not** reported as a defect. (Reporting "no schema found" or "no sitemap" from tools that cannot see them is a classic false-finding trap; I have deliberately avoided it.)

Section 8 lists exactly what to run — and with which tool — to close out every `[Verify]` item in ~30 minutes once you have network access, Google Search Console, or a Screaming Frog export.

> **Note on the requester.** This audit was requested from an account associated with *Andre Meloni Photography*, a wedding photographer serving the same South Coast / Southern Highlands NSW market. Two Folk is therefore a **direct competitor**, and this reads as a competitive-intelligence audit of a public website — a standard, legitimate use of public search data. The recommendations are written so they are useful whether the goal is to fix this site or to understand where it is beatable.

---

## 2. Business snapshot (established via search)

| Attribute | Finding | Confidence |
|---|---|---|
| Business | **Two Folk** — wedding photography **and** videography | [Confirmed] |
| People | Brothers **Taz & Reid** | [Confirmed] |
| Base | **Shoalhaven / Nowra / Kiama**, NSW | [Confirmed] |
| Service area | Southern Highlands, South Coast NSW, Batemans Bay → Sydney | [Confirmed] |
| Style/positioning | "Editorial meets documentary," emotional storytelling, authenticity | [Confirmed] |
| Pricing | Combined photo + cinematography packages from **$7,799** | [Confirmed] |
| Social proof | 5★ on Wedlockers, Junebug Weddings, Wedded Wonderland | [Confirmed] |
| Social | Instagram **@two.folk**; Facebook **/twofolkfilms** (~944 likes) | [Confirmed] |
| Second domain | **twofolkfilms.com.au** — separate, still live, same brothers | [Confirmed] |

---

## 3. Executive summary

**Overall health: at risk for organic growth.** Two Folk has strong real-world credibility (premium pricing, editorial recognition, genuine 5★ reviews) but is **under-built for search**. The brand's search equity is split across two domains, the primary site appears to be a thin, few-page presence, and its most valuable asset for local SEO — location and venue keywords — is barely used where it counts. In the competitive SERPs I sampled for the core commercial terms ("South Coast wedding photographer," "Southern Highlands wedding photographer," "[town] wedding photographer"), **Two Folk did not appear**, while a dozen direct competitors did.

### Top 5 priorities

1. **Resolve the two-domain split** (`twofolk.com.au` vs `twofolkfilms.com.au`). One business, one brand, two indexed websites is diluting authority, citations, and backlinks. — *Critical*
2. **Geo-optimise the title tag and homepage.** The current title carries no location. Every ranking competitor leads with region. — *High, quick win*
3. **Build out pages/content.** A near-single-page site cannot rank for the range of terms couples search. Add service-area and venue landing pages plus a real-weddings journal. — *High*
4. **Consolidate local citations & Google Business Profile** under the primary brand/domain. — *High*
5. **Run the technical verification checklist** (Section 8) — image weight/Core Web Vitals and schema are the likely technical weak spots for an image-heavy photographer site. — *High*

### Quick wins (low effort, do this week)

- Rewrite the homepage `<title>` and meta description to include region + service (draft in §6.1).
- Confirm which domain is canonical and 301-redirect the other to it (§5).
- Point every directory listing and social profile at the **one** chosen domain (§7.3).

---

## 4. Findings — Brand & domain architecture (the headline issue)

### 4.1 One brand is split across two live domains — [Confirmed]

- **Issue:** Two indexed websites exist for the same business: `twofolk.com.au` ("Two Folk — Wedding Photography & Videography," the combined photo+video brand) and `twofolkfilms.com.au` ("Two Folk Films," the older videography brand). Both are live, both are indexed, both are run by Taz & Reid.
- **Impact: High.** Search engines distribute authority per-domain. Backlinks and citations earned by one domain do **not** pass ranking value to the other. Right now the equity is fragmented:
  - Directory/backlink profile skews to the *films* domain — e.g. the Wedlockers business profile is `wedlockers.com.au/b/two-folk-films`, the Facebook page is `/twofolkfilms`, and third-party data aggregators index "Two Folk Films" as the entity.
  - Two domains targeting the same brand + service terms invites **keyword cannibalisation** and brand confusion (which URL should rank for "Two Folk"?).
- **Evidence:** Search consistently returns both domains for brand queries; `twofolkfilms.com.au` shows a richer indexed page set (`/services/meet-us/`, `/services/our-films/`, `/services/faq/`, `/slides/wedding-films/`) than `twofolk.com.au`, which surfaces essentially only its homepage. Citations resolve to the "films" brand.
- **Fix:** Pick the **single** canonical domain (recommended: `twofolk.com.au`, since it represents the full photo + video offering and the current brand name @two.folk). Then:
  1. 301-redirect every URL on the retired domain to its closest equivalent on the keeper (not a blanket redirect to the homepage — map page-to-page where content exists).
  2. Keep the retired domain registered and the redirects live **permanently** so historical backlinks keep flowing.
  3. Update every citation, directory, and social profile to the keeper (§7.3).
  4. If both domains genuinely must stay (e.g. a deliberate sub-brand strategy), at minimum make the content non-duplicative and cross-link them — but for a two-person studio, consolidation is almost always the right call.
- **Priority: 1 (Critical).**
- **[Verify]** the current redirect behaviour between the domains, and whether `www`/non-`www` and `http`/`https` variants all resolve to one canonical host.

---

## 5. Findings — Crawlability & indexation

### 5.1 Very thin indexed footprint — [Strong inference]

- **Issue:** `twofolk.com.au` appears to expose only a homepage (or very few pages) to search. Site-scoped and page-name searches never surface interior URLs such as `/about`, `/portfolio`, `/pricing`, `/contact`, or a blog.
- **Impact: High.** A site with almost no indexable pages has almost no surface area to rank. Couples don't only search "wedding photographer" — they search by **region** ("South Coast wedding photographer"), **town** ("Berry / Kiama / Kangaroo Valley wedding photographer"), **venue** ("[venue name] wedding photographer"), and **service** ("wedding videographer," "elopement photographer"). With one page, you can target one of those, not dozens.
- **Evidence:** Repeated site-scoped queries return the homepage plus unrelated results; no interior pages of `twofolk.com.au` were found in the index, in contrast to the sister `twofolkfilms.com.au` which does expose multiple interior pages.
- **Fix:** Build a proper page architecture (see §7.1). At minimum: Home, About/Meet Us, Portfolio/Galleries, Weddings (photo), Films (video), Investment/Pricing, Contact, plus a Journal and a set of service-area/venue pages.
- **Priority: 1 (Critical) for growth.**
- **[Verify]** the true indexed count via Google Search Console **Pages** report (the authoritative source) and a crawl. Search-operator counts are unreliable and must not be treated as exact.

### 5.2 Crawl-control files — [Verify]

- Could not fetch `robots.txt` or `sitemap.xml`. Confirm that: `robots.txt` exists and does not block important paths; it references an XML sitemap; the sitemap exists, is submitted in GSC, and lists only canonical, indexable, 200-status URLs.
- **Priority: High** to verify — a stray `Disallow: /` or a missing sitemap on a small site is catastrophic and common on template builds.

### 5.3 Canonicalisation & duplication — [Verify]

- Confirm self-referencing canonical tags, a single host variant (`https://` + one of `www`/non-`www`), consistent trailing slashes, and that no interior content is duplicated across the two domains. Cross-domain duplicate galleries/testimonials would be a real problem if both domains stay live.

---

## 6. Findings — On-page SEO

### 6.1 Homepage title tag & meta description carry no location — [Confirmed for title]

- **Issue:** The homepage title is **"Two Folk - Wedding Photography & Videography"** — brand + service, but **zero geographic qualifier**. For a location-dependent service, that omits the single most important ranking and click signal.
- **Impact: High, and it's a quick win.** Every competitor that ranks leads with place:
  - *"Southern Highlands Wedding Photographers | Olguin Photography"*
  - *"Southern Highlands & Bowral Wedding Photographer | Documentary Style | Dan Cartwright"*
  - *"South Coast and Southern Highlands Wedding Photographer"* (Michael Boyle)
  - *"South Coast Wedding Photographer | Kiama, Shoalhaven, Nowra"* (Translucent)
- **Fix:** Rewrite to lead with region + primary service, keep it ~50–60 characters, brand at the end. Draft options:
  - `South Coast & Southern Highlands Wedding Photographer | Two Folk`
  - `Wedding Photographer & Videographer — South Coast NSW | Two Folk`
  Meta description draft (~150–160 chars, benefit + place + proof + CTA):
  > *Two Folk — editorial-documentary wedding photography & film for the South Coast, Southern Highlands & Sydney. Brothers Taz & Reid. Enquire about available dates.*
- **Priority: 2 (High / quick win).**

### 6.2 Per-page titles, meta descriptions, headings — [Verify]

- With interior pages not crawlable, I can't audit uniqueness of titles/descriptions, H1 presence/uniqueness, or heading hierarchy. Once pages exist (§7.1), enforce: one keyword-bearing H1 per page, unique geo/venue-aware titles, logical H1→H2→H3 order. **[Verify]** with a crawl.

### 6.3 Image optimisation — [Verify] — *treat as high-priority for this site type*

- A wedding photographer's site is almost entirely large images, which makes this the **most likely technical weakness** and the biggest Core Web Vitals risk. When you can inspect the site, check: descriptive alt text on portfolio images, descriptive file names (not `DSC_0473.jpg`), modern formats (WebP/AVIF), correct responsive `srcset` sizing, compression, lazy-loading below the fold, and explicit width/height to prevent layout shift. **Do not assume these are wrong** — but they are the first thing to measure.

---

## 7. Findings — Content, local & competitive

### 7.1 No content/venue/service-area pages — missing the core wedding-SEO play — [Strong inference]

- **Issue:** No journal/blog or location/venue landing pages were found. This is *the* proven organic channel for wedding photographers.
- **Impact: High opportunity.** Competitors rank by publishing real-wedding stories tagged to venues and regions, capturing long-tail intent ("[venue] wedding photographer," "Kangaroo Valley wedding photographer"). Example in this market: Eliza Jade Photography maintains a `/blog/tag/southern+highlands+wedding+photographer` archive; Red Berry and Dan Cartwright enumerate every town they serve.
- **Fix:** Ship two content types:
  1. **Service-area pages** — one substantive page each for South Coast, Southern Highlands, Shoalhaven, Kiama, Berry, Kangaroo Valley, Sydney. Unique copy, local galleries, relevant venues — not thin doorway duplicates.
  2. **Real-wedding journal posts** — one per shoot, titled and structured around the **venue** + region, with 800+ words, a full gallery, alt text, and internal links to the matching service-area page and enquiry page.
- **Priority: 3 (High).**

### 7.2 E-E-A-T & trust — mostly a strength, verify the basics — [Confirmed strength / partial Verify]

- Strengths: named real people (Taz & Reid), genuine testimonials, third-party editorial recognition (Junebug, Wedded Wonderland, Wedlockers), premium transparent pricing. This is good Experience/Trust signal.
- **[Verify]** the trust hygiene: visible contact details/NAP, an enquiry form, privacy policy, and HTTPS across all pages. Confirm reviews are also surfaced with review **schema** where genuine (§8).

### 7.3 Local SEO — citations fragmented, GBP unverified — [Confirmed / Verify]

- **Issue:** Local ranking depends on consistent **NAP** (Name, Address, Phone) and a well-optimised **Google Business Profile**. Two Folk's citations are split between "Two Folk" and "Two Folk Films," and across two domains.
- **Impact: High** for map-pack and local-intent visibility.
- **Fix:**
  1. Standardise NAP and point **all** listings (Wedlockers, Oneflare, Wedding.com.au, WeddingDiaries, Junebug, Wedded Wonderland, Zola, Easy Weddings) to the **one** chosen domain and brand name.
  2. Claim/optimise the **Google Business Profile**: correct category (Wedding photographer / Videographer), service-area set to the Shoalhaven→Sydney corridor, photos, services, and steady review flow. **[Verify]** current GBP state (not checkable here; AU local results aren't visible from this environment).
- **Priority: 3 (High).**

### 7.4 Competitive context — [Confirmed]

For the commercial head terms, the SERPs are owned by geo-optimised, content-rich competitors. Direct rivals to benchmark against: **Olguin Photography** (award-driven, dark/editorial), **Dan Cartwright** (Bowral, documentary, 20+ yrs, town-by-town pages), **Michael Boyle**, **McKay Photography**, **Translucent Photography** (Kiama/Shoalhaven/Nowra title), **Red Berry Photography** (exhaustive service-area list), and directory aggregators (Wedlockers, Oneflare, Wedding.com.au) that rank above individual studios. The common thread among the winners: **location in the title, many indexed pages, and venue/real-wedding content.** Two Folk currently does none of the three.

---

## 8. Technical verification checklist (close these with network access / GSC / Screaming Frog)

None of the below are reported as defects — they are the items this environment could not inspect. Each line names the tool that answers it.

| # | Item | How to check |
|---|---|---|
| 1 | Indexed page count (authoritative) | GSC → Pages report |
| 2 | robots.txt present, not over-blocking, links sitemap | Fetch `/robots.txt` |
| 3 | XML sitemap exists, submitted, canonical-only URLs | Fetch `/sitemap.xml`; GSC → Sitemaps |
| 4 | Redirects between the two domains; www/non-www; http→https | `curl -I` each variant / Screaming Frog |
| 5 | Canonical tags self-referencing & consistent | Screaming Frog / View Source |
| 6 | Meta robots (no accidental `noindex`) | Crawl / GSC → Page indexing |
| 7 | Structured data — LocalBusiness, Person, ImageObject, Review, VideoObject, BreadcrumbList | **Rich Results Test** / Schema validator (renders JS — `web_fetch`/`curl` cannot see JS-injected JSON-LD) |
| 8 | Core Web Vitals (LCP/INP/CLS) — image-heavy → LCP risk | PageSpeed Insights + GSC → Core Web Vitals |
| 9 | Image alt text, file names, WebP/AVIF, srcset, lazy-load, dimensions | Crawl / DevTools |
| 10 | Mobile-friendliness, viewport, tap targets, no horizontal scroll | DevTools device mode |
| 11 | HTTPS everywhere, valid cert, no mixed content | Browser / SSL check |
| 12 | Heading structure (single H1, logical order) per page | Crawl |
| 13 | Internal linking / orphan pages | Crawl |
| 14 | Google Business Profile completeness & reviews | Google Maps / GBP dashboard |
| 15 | Duplicate content across the two domains | Copyscape / manual compare |

---

## 9. Prioritised action plan

**Critical (do first — blocking growth)**
1. Choose one canonical domain; 301 the other page-by-page; keep redirects permanent (§4.1).
2. Verify no accidental de-indexing: robots.txt, meta robots, sitemap, canonical host (§5.2, §5.3, checklist 2–6).

**High impact**
3. Build the page architecture: About, Portfolio, Weddings, Films, Investment, Contact, + service-area pages (§5.1, §7.1).
4. Launch a venue-led real-weddings journal; publish consistently (§7.1).
5. Consolidate citations + optimise Google Business Profile under one brand/domain (§7.3).
6. Measure & fix images/Core Web Vitals (checklist 8–9).

**Quick wins (this week)**
7. Rewrite homepage title + meta description with region + service (§6.1).
8. Add/verify LocalBusiness + Person + Review + VideoObject schema (checklist 7).
9. Repoint all social/directory profiles to the one domain (§7.3).

**Long-term**
10. Earn region-relevant backlinks (venue partnerships, planner features, publication submissions) to the **single** domain.
11. Expand service pages into a topical cluster (elopements, engagements, per-venue guides) with strong internal linking.
12. Track rankings for the target geo terms and iterate against the competitors in §7.4.

---

## 10. Confidence & limitations recap

- The domain-split, missing-location-in-title, thin-index, and no-content-pages findings are **well-supported by public search data** and are safe to act on now.
- Ranking/visibility statements are **directional**: the search tool available here is US-centric, so exact AU-local positions must be confirmed in GSC or a local rank tracker.
- Everything in Section 8 is **unverified by design** (no network access) and must be checked before being called a defect. Re-run this audit with a crawl + GSC access for the full technical layer.

---

## Sources

- [Two Folk — Wedding Photography & Videography (homepage)](https://twofolk.com.au/)
- [Two Folk Films (second domain)](https://twofolkfilms.com.au/) · [Meet Us](https://twofolkfilms.com.au/services/meet-us/) · [Our Films](https://twofolkfilms.com.au/services/our-films/) · [FAQ](https://twofolkfilms.com.au/services/faq/)
- [Two Folk on Instagram (@two.folk)](https://www.instagram.com/two.folk/) · [Two Folk Films on Facebook](https://www.facebook.com/twofolkfilms/)
- [Two Folk Films — Wedlockers profile](https://www.wedlockers.com.au/b/two-folk-films) · [Two Folk Films — aiHit company data](https://www.aihitdata.com/company/01F737C0/two-folk-films/overview)
- Competitor / market SERPs: [Olguin Photography](https://olguinphotography.com.au/) · [Dan Cartwright](https://www.dancartwright.com.au/) · [Michael Boyle](https://www.michaelboyle.com.au/) · [McKay Photography](https://mckayphotography.com.au/) · [Translucent Photography](https://translucentphotography.com/south-coast-wedding-photographer/) · [Red Berry Photography](https://www.southcoastphotographer.com.au/)
- Directories: [Wedlockers — Southern Highlands](https://www.wedlockers.com.au/wedding-photographers/southern-highlands/) · [Oneflare — Nowra](https://www.oneflare.com.au/wedding-photographer/nsw/nowra) · [Wedding.com.au — Nowra](https://www.wedding.com.au/wedding-photographer/nsw/nowra) · [WeddingDiaries — Southern Highlands](https://www.weddingdiaries.com.au/wedding-photography/nsw/southern-highlands/)
- Content-SEO benchmark: [Eliza Jade — Southern Highlands tag archive](https://www.elizajadephotography.com/blog/tag/southern+highlands+wedding+photographer)

*Prepared as a search-presence audit under network-restricted conditions. Complete the Section 8 checklist for the full technical picture.*
