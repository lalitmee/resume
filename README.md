# Lalit Kumar - Resume

The primary resume positions Lalit as a Senior Software Engineer, with detailed Nykaa experience, concise earlier roles, selected projects, and technical skills in a two-page layout.

`resume.tex` is the primary document, with content in `resume/current.tex` and layout in `resume/current-preamble.tex`. The older role-specific versions remain available for later tailoring; they have not received this content update.

## Build a resume

Docker is the only build dependency. Build the primary resume with:

```bash
./build.sh
# or ./build.sh current
```

The result is `dist/resume.pdf`. The first build downloads the pinned TeX Live image. Generated files stay outside version control.

Build an older role-specific PDF with:

```bash
./build.sh frontend
./build.sh fullstack
./build.sh tech-lead
./build.sh ai-developer
```

Use `./build.sh all` to build the primary resume and every role-specific version. PDFs are written to `dist/`.
