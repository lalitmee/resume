# Repository Guidelines

## Project Overview

LaTeX (Awesome-CV) resume and cover letter repository. `resume.tex` is the entry point, reading content from `resume/current.tex` and layout from `resume/current-preamble.tex`.

## Structure

- `resume.tex`, `resume/` — primary two-page resume entry point, content, and preamble
- `cv.tex`, `cv/` — CV files
- `coverletter.tex` — cover letter source
- `resume.json` — structured JSON resume data
- `fonts/`, `profile.jpg`, `awesome-cv.cls` — assets and LaTeX class
- `build.sh`, `Dockerfile` — containerized build setup (output goes to gitignored `dist/resume.pdf`)

## Build & Verification

- `./build.sh` — builds `dist/resume.pdf` using Docker (only required build dependency; first run pulls the pinned TeX Live image)
- Inspect rendered PDF pages after layout/content changes to ensure page count and spacing stay clean.

## Commit Guidelines

Follow strict Conventional Commits (enforced via `.githooks/commit-msg`):
- Header max 52 chars: `type(optional-scope): lowercase imperative subject` (no trailing period)
- Optional body separated by one blank line, wrapped at 72 chars (URLs exempt)
- No `Co-authored-by` or AI attribution trailers
- Do not commit or push unless explicitly asked.
