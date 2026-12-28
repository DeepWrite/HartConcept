# HartConcept

`HartConcept` is the public release surface for the SNU classics-reading course on H. L. A. Hart's *The Concept of Law*.

## 2026 Winter · E11.104-006

Only `winter-2026/` is the Jekyll source. Edit the dates in `winter-2026/_data/schedule.yml` and selective instructor reading suggestions in `winter-2026/_data/corrections.yml`. Use the Parkyoungsa 2026 edition for Korean page numbers. The suggestions are not official publisher errata. Do not sync the summer translation or its automated errata into this edition.

The chapter number joins the schedule, the ten prep guides and the corrections. Explain course-wide terms at `/texts/#policy`. Set `kind: 강의 지정어` for a course convention (not an error), `kind: 독해 주의` for a reading question, and omit `kind` for a substantive correction. The public `_data/readings.yml` maps chapters 5, 6, 7 and 9 to the bibliography, sheet number and Postscript passage. Keep the translated excerpts and instructor drafts out of this repository. Check sheet numbers against the separately reviewed eTL handout before release.

In `_data/corrections.yml`, use `topic: reference` to connect selected occurrences to `/texts/#reference`; distinguish the use of a criterion from naming, denotation and textual mention.

The winter reader uses only the matching chapters of the existing `OriginalText/CHAPTERS/` release. At every build `_plugins/reading_window.rb` uses the schedule and Korean noon. Open with I and II, then show the most recently completed chapter and the next assignment (II + III, III + IV, etc.). Count distinct printed pages of the body, Hart notes and Green notes together. Where the pair exceeds the 66-page course limit, show only the next assignment (currently VII, VIII, IX and the Postscript). Both Postscript classes share one reading through noon on the second meeting; after that the reader closes. Keep links conditional on `site.data.current_readings`; do not add permanent URLs to guides or the search index.

Run `ruby .github/check-reading-window.rb` to verify the schedule boundaries independently of today's date. Pages rebuilds on pushes, manual dispatch and scheduled runs at 12:07 and 12:37 KST with a 13:17 retry on Monday, Wednesday and Friday. Scheduled runs can start late. If the live index lags, check the latest Pages run and dispatch `pages.yml` on main if necessary; do not edit the dates or republish old build artifacts to force a transition.

Run `bundle exec jekyll build` and `ruby .github/check-course.rb` from the repository root. The check runs in CI and before Pages upload. Review new routes and assets explicitly in that check. Preview with `bundle exec jekyll serve` at `/HartConcept/`. Pushing to main triggers deployment; release is a separate decision.

The summer 002 tree is preserved at commit `0538673c321c26564b893aa7ed0a60c5a4caec64` (local tag `summer-2026-002`). Use a separate checkout for historical builds, not a second public copy. The winter archive page only describes the previous course. Exclusion from Pages does not restrict access to files already in a public Git history.

## Historical Summer Surface (outside the winter build)

- Temporary original / translation publication pages:
  `08-book-original.md`, `09-book-translation.md`, `OriginalText/`,
  `TRANSLATIONS/`
- Living errata page for the locked 2026 summer printed translation:
  `TRANSLATIONS/translation-errata-2026-summer.md`
- Course-facing Jekyll / Just the Docs pages:
  `_config.yml`, `index.md`, `03-syllabus.md`, `04-lectures.md`,
  `05-assignments.md`, `15-ai-policy.md`, `19-final-paper.md`, and related numbered markdown pages.
- Final public release snapshots:
  copied deliberately from `source-library` only after a release decision.

## Internal Work Surfaces

Correction logs, sync diffs, QMD transition maps, production notes, and other
private workflow records do not belong in this public course-site repo. Keep
them in the private work/master layer and copy only finished class-facing
snapshots into `HartConcept`.

## Repeat Offering Publication Tiers

This site is designed to survive repeated offerings of the Hart course, not only
the 2026 summer section. Class materials should therefore be separated by public
function before publication.

| Tier | Examples | Rule |
| --- | --- | --- |
| Always-public reading tools | argument-analysis toolkit, common terms, presentation template, chapter and critic-reading pre-guides that do not give answers | May stay public across offerings. Keep them as reading lenses, not answer keys. |
| Current-course public records | section syllabus, AI policy, group assignments, print errata for a named course edition | Publish only when useful for the current course window. Archive or hide from navigation before the next offering if the record is section-specific. |
| Post-class public review | model presentations, completed argument guides, anonymized representative questions and reading corrections | Release only after the relevant class or presentation has occurred. Do not expose them as pre-class aids for future students unless deliberately reclassified. |
| Enrolled-only or internal materials | name-bearing student questions, classroom response notes, lecture transcript intake, grading-sensitive diagnosis | Do not publish on GitHub Pages as-is. Use source-library for internal records and eTL or another access-controlled surface for enrolled-student-only release. |

Student question responses may become public only after names and evaluation
traces are removed and the material is rewritten as thematic representative
questions. Raw or name-bearing versions belong in `source-library`.

## Legacy Surfaces

- Generated B5 / TeX translation layer:
  `TEX/trans-chapters/`
- Earlier summer translation slice:
  `TEX/trans-chapters/sections/2025-summer-version/`

`HartConcept/TRANSLATIONS/` and `HartConcept/OriginalText/` remain public-course
release snapshots, not the working master. They may be temporarily published
during the course, but should be updated only from an approved release bundle.

Treat TeX/B5 files in this repo as legacy or released build artifacts. Current
B5 production work belongs outside this public site repo until a release
decision is made.

The locked `2026년 6월 여름계절학기 인쇄본` is recorded in source-library's
print-lock baseline, not published from this site repo. Do not restore the B5
PDFs here; publish later corrections through source-library and the public
errata page.

## 2026 Summer Deadlines

- Translation third version print-ready target: 2026-06-17.
- Blocked / low-production period: 2026-06-18 to 2026-06-21.
- Course start: 2026-06-24.
- Course end: 2026-07-27.
