# Resume and Cover letter

I have created my resume and cover letter using `latex`.

You can download it from [here](https://github.com/lalitmee/resume/files/13624966/Lalit_Kumar_Resume.pdf)

## Build a resume

Docker is the only build dependency. Build a role-specific PDF with:

```bash
./build.sh frontend
./build.sh fullstack
./build.sh tech-lead
./build.sh ai-developer
```

Use `./build.sh all` to build every version. PDFs are written to `dist/`. The first build downloads the pinned TeX Live image.
