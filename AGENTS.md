# Church PPT Workspace Instructions

This repository is a light Codex workspace for building church presentation slide decks.

## Core Workflow

1. Treat `template.pptx` as the required source template for every deck.
2. Start each new service deck by copying `template.pptx`; do not build a deck from a blank presentation.
3. Preserve the template's slide layouts, colors, typography, spacing, and visual style unless the user explicitly asks for a change.
4. Read all available files under `inputs/<service-date>/`, including `raw/`, before editing the deck.
5. Write the finished deck to `outputs/<service-date>-service.pptx`.
6. Write the fact-check report to `outputs/<service-date>-fact-check.md`.

## Template Fidelity Rules

- Build the final PPTX from duplicated/copied slides in `template.pptx`; raw/source PPTX files are content sources only and must not define the final style.
- Use the current sample slides by purpose as listed in `README.md`. Replace the sample text and numbers, set the order from the service agenda, and omit unused samples from the final deck.
- For each new slide, choose the closest existing template slide type before editing text:
  - cover slide
  - centered service-action slide, such as silent prayer, call to worship, prayer, reading, sermon, response, blessing
  - scripture passage slide
  - Lord's Prayer slide
  - hymn title slide
  - hymn lyric slide
  - doxology slide in the same format as hymn lyrics
  - announcement slide
  - sermon title or sermon outline slide
- Do not create new blank slides, new text boxes, or ad hoc shapes for normal service content when a template slide type already exists.
- Preserve all existing template geometry and styling: slide size, backgrounds, shape positions, margins, line spacing, paragraph alignment, fonts, font sizes, bold settings, colors, fills, and line styles.
- Match each sample's divider treatment. The centered `宣召` page has no divider. Announcement pages use the expanded body area without a divider.
- When editing PPTX XML directly, clone the existing template paragraph/run structure and replace text only. Do not rebuild paragraphs/runs from scratch, because that can lose centering, font, color, and bold formatting.
- When using PowerPoint automation, duplicate the matching template slide first, then replace text inside the existing template shapes/placeholders.
- Source/provenance text belongs in `outputs/<service-date>-fact-check.md`, not on worship slides, unless the user explicitly asks for visible source text.

## Slide Formatting Rules

- Hymn title slides must follow the template hymn title format exactly:
  - centered title and metadata
  - title line format: `<hymn-number> <hymn-title>`
  - do not prefix hymn numbers with `#`
  - second line format: `詩集：生命聖詩，<hymn-number>`
  - leave unused author/composer/source lines blank instead of adding visible source labels
- Hymn lyric slides must use the centered lyric template format. Split long songs across additional duplicated lyric slides rather than shrinking text, changing alignment, or crowding a slide.
- Announcement slides must use the announcement template format with the template title shape and body shape. Do not turn announcement pages into centered lyric/title slides.
- When the bulletin DOCX supplies announcement copy, project it verbatim in the original order, including list numbering, wording, spelling, punctuation, and spaces. Group consecutive items on one slide when they fit at the template text size and spacing. Use line breaks and page breaks for fit. Keep announcement pages free of titles, dividers, and added labels or continuation text. The separate `歡迎與報告` cue and prayer focus keep their own template formats.
- Scripture slides must use the scripture template format with the reference as the heading and the verse text below it.
- Sermon section slides may show the sermon point and passage reference, but every Bible passage cited by the sermon outline or raw sermon slides must also appear nearby with the full verified Bible text, not only a reference/title.
- If the sermon raw files cite a Bible reference in abbreviated form, resolve it to the full book/chapter/verse, verify it from BibleGateway `CUVMPT`, and place the full Traditional Chinese text on scripture slides.
- If raw sermon files disagree about a reference, prefer the latest or most specific source and document the discrepancy in the fact-check report.

## Input Files

Each service input folder may include:

- `raw/`: unprocessed source files from the user, such as PPTX, DOCX, PDF, TXT, images, screenshots, and previous decks.
- `agenda.md`: service order, slide sequence, Bible passages, song list, and requested announcements.
- `lyrics.md`: user-provided lyrics. Use this when lyrics are not from the default hymn website.
- `notes.md`: speaker names, sermon title, special formatting notes, ministry announcements, and other context.
- `sources.md`: source links, Bible references, hymn references, and source overrides.

When `raw/` contains files, extract their useful content into the four Markdown working files before building the final deck. Treat raw PPTX files as source material only; the finished deck must still be copied from `template.pptx`.

If a detail appears in more than one file, prefer the user's latest or most specific instruction.

## Required Sources

- Bible source: use BibleGateway with `version=CUVMPT`, based on the user's source pattern:
  `https://www.biblegateway.com/passage/?search=<PASSAGE>&version=CUVMPT`
- Bible text must be `中文圣经和合本`.
- Hymn source: use `http://www.christianstudy.com/lifehymns.html` unless the user provides lyrics directly in `inputs/<service-date>/lyrics.md`.
- Do not rely on memory for Bible passages or hymn lyrics. Verify the text against the required source when creating the slides.

## Language And Text Rules

- All slide text must be Traditional Chinese.
- Convert user-provided Simplified Chinese to Traditional Chinese before placing it on slides.
- Keep source names, acronyms, URLs, and proper nouns unchanged when conversion would be incorrect.
- Use Chinese punctuation consistently in slide text.

## Fact Check

After updating a deck, create or update the fact-check report with:

- Bible passages used, the BibleGateway URL checked, and whether the slide text matches `中文圣经和合本`.
- Songs used, the Christian Study hymn source checked, or a note that lyrics were user-provided.
- Confirmation that slide text is Traditional Chinese.
- Confirmation that the deck was made from `template.pptx`.
- Confirmation that the deck visually follows `template.pptx` formatting.
- Any items that could not be verified because a source was unavailable.

If online verification is blocked or unavailable, state that clearly in the fact-check report and list the exact items that still need manual review.

## Required Style QA

Before final delivery:

- Render the finished PPTX to images when a renderer is available, then inspect the contact sheet and full-size renders for formatting drift.
- Check hymn title slides for centering, correct template font/color, no leading `#`, and no visible source/provenance line.
- Check hymn lyric slides for centered template formatting and reasonable lyric density.
- Check announcement slides for the announcement template layout.
- Check scripture and sermon-reference slides for full verse text, not only passage headings.
- Check for stale template text from prior services.
- If editing PPTX XML, run or perform a style audit comparing edited text shapes against the corresponding template slide type. Paragraph and run styles should match the template except where the user explicitly requested a design change.
- If visual rendering or style auditing is unavailable, state that limitation in the fact-check report and list the slides that need manual review.
