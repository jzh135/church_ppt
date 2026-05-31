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
