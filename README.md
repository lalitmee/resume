# Role-Targeted Resume

LaTeX resumes for frontend, full-stack, technical-lead, and AI-developer opportunities. See [Build a resume](#build-a-resume) for the Docker-only PDF workflow.

## Build a resume

Docker is the only build dependency. Build a role-specific PDF with:

```bash
./build.sh frontend
./build.sh fullstack
./build.sh tech-lead
./build.sh ai-developer
```

Use `./build.sh all` to build every version. PDFs are written to `dist/`. The first build downloads the pinned TeX Live image.
