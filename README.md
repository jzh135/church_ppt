# Church PPT Workspace

Lightweight workspace for Codex-built church presentation decks.

## Start A New Service Deck

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new-service.ps1 -Date 2026-06-07 -Title "主日崇拜"
```

This creates:

- `inputs/2026-06-07/raw/`
- `inputs/2026-06-07/agenda.md`
- `inputs/2026-06-07/lyrics.md`
- `inputs/2026-06-07/notes.md`
- `inputs/2026-06-07/sources.md`
- `outputs/2026-06-07-service.pptx`
- `outputs/2026-06-07-fact-check.md`

Fill the input files, then ask Codex to update the copied deck. Codex should follow `AGENTS.md`, keep the PowerPoint template style, use BibleGateway `CUVMPT` for Bible text, use Christian Study Life Hymns unless lyrics are provided, and make all slide text Traditional Chinese.

## Current PowerPoint Template

`template.pptx` contains 24 editable sample slides in the approved 4:3, burgundy-and-gold design with Microsoft JhengHei. Duplicate the closest sample, replace its placeholders, and arrange the deck according to the new service agenda.

| Content | Template slides |
| --- | --- |
| Cover, silent prayer, call to worship | 1–3 |
| Scripture with two verses, three verses, or one long verse | 4, 17, 20 |
| Unnumbered or numbered hymn title | 5, 9 |
| Verse or chorus lyrics | 6, 10 |
| Public prayer and Lord's Prayer | 7–8 |
| Welcome, multiple announcements on one slide, longer announcement, prayer focus | 11–14 |
| Pastoral prayer and Scripture reading cues | 15–16 |
| Sermon title and outline | 18–19 |
| Response cue, doxology, blessing, closing silent prayer | 21–24 |

Slide 3 keeps `宣召` and `會眾起立` centered. Slide 12 shows two numbered announcements in separate paragraphs. Slide 13 shows one longer announcement. Use the bulletin DOCX wording and order, and group consecutive items when they fit at the template's text size. Both announcement samples use the expanded body area without a title or divider. Slide 22 uses the regular hymn lyric design. The Lord's Prayer and doxology contain the approved text. Select those pages when the week's service agenda calls for them.

## Using Raw Input Documents

Put any unprocessed materials in `inputs/<service-date>/raw/`. This can include `.pptx`, `.docx`, `.pdf`, `.txt`, images, screenshots, or previous decks.

Codex should read `raw/` first, convert or summarize the useful content into `agenda.md`, `lyrics.md`, `notes.md`, and `sources.md`, then build the final deck from the copied `template.pptx`. Raw PPT files are content sources only, not presentation templates.

## Prompt To Use With Codex

After creating the service folder and placing any source documents in `inputs/<service-date>/raw/`, use this prompt:

```text
Please build the church presentation deck for <service-date> / <service-title>.

Follow AGENTS.md exactly.

Use:
- inputs/<service-date>/raw/ for any source PPTX, DOCX, PDF, TXT, images, screenshots, or previous decks I provided.
- inputs/<service-date>/agenda.md for the service order, slide sequence, Bible passages, songs, and announcements.
- inputs/<service-date>/lyrics.md for user-provided lyrics that should override the default hymn website.
- inputs/<service-date>/notes.md for sermon title, speaker, announcements, formatting notes, and other context.
- inputs/<service-date>/sources.md for Bible references, hymn references, source links, and source overrides.

First, read all input files and raw documents. If raw files contain useful content, extract or summarize that content into agenda.md, lyrics.md, notes.md, and sources.md before editing the deck.

Build the final PowerPoint by modifying outputs/<service-date>-service.pptx, which must remain based on template.pptx. Preserve the template format, layouts, colors, fonts, spacing, and style.

Bible text must come from BibleGateway using version=CUVMPT:
https://www.biblegateway.com/passage/?search=<PASSAGE>&version=CUVMPT

Bible text must match 中文圣经和合本. Hymn lyrics must come from http://www.christianstudy.com/lifehymns.html unless I provided lyrics in lyrics.md. All slide text must be 繁體中文.

After updating the deck, create or update outputs/<service-date>-fact-check.md with the Bible passages checked, hymn sources checked, confirmation that the deck came from template.pptx, confirmation that slide text is 繁體中文, and any items that could not be verified.
```
