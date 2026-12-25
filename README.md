<div align="center">

# 📄 Modular LaTeX CV

**A scalable, role-based CV system built with LaTeX.**
Write once, tailor for every job — all from a single repository.

[![LaTeX](https://img.shields.io/badge/LaTeX-pdflatex-008080?style=for-the-badge&logo=latex&logoColor=white)](https://www.latex-project.org)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

[Tiếng Việt](README-vi.md)

</div>

---

## Table of Contents

- [Why This Template](#why-this-template)
- [Repository Structure](#repository-structure)
- [How It Works](#how-it-works)
- [Getting Started](#getting-started)
- [Creating a Role-Specific CV](#creating-a-role-specific-cv)
- [Using with Overleaf](#using-with-overleaf)
- [Author](#author)
- [License](#license)

---

## Why This Template

| Problem | Solution |
|---|---|
| Duplicating entire `.tex` files for each job application | A shared `base/` with reusable sections — edit once, apply everywhere |
| Forgetting to update a bullet point across multiple CVs | Role variants import directly from `base/`, so changes propagate automatically |
| Messy folder of unrelated PDF exports | Each role has its own directory under `position/` |

---

## Repository Structure

```text
nguyenvanminh-cv-latex/
├── build.ps1                      # Build and validate the public CV
├── public/                        # Published base PDF
├── base/                          # Shared CV content & layout (single source of truth)
│   ├── main.tex                   # Base document entry point
│   ├── preamble.tex               # Packages, page geometry, fonts
│   ├── commands.tex               # Custom LaTeX commands & environments
│   └── sections/
│       ├── header.tex             # Name, title, contact info
│       ├── summary.tex            # Professional summary
│       ├── education.tex          # Education background
│       ├── skills.tex             # Technical skills
│       ├── projects.tex           # Project highlights
│       ├── experience.tex         # Work experience
│       └── awards.tex             # Awards & certifications
│
├── position/                      # Role-specific CV variants
│   └── company-position-role/
│       └── main.tex               # Template that imports the base CV
│
├── project/                       # Local project references ignored by Git
│
├── README.md                      # English documentation
├── README-vi.md                   # Vietnamese documentation
└── LICENSE
```

### Key Directories

| Directory | Purpose |
|---|---|
| `base/` | The canonical CV — all shared content lives here. Build directly for a general-purpose PDF. |
| `position/company-position-role/` | The template to copy for each application. |
| `project/` | Local project repositories to consult when tailoring the CV. |

---

## How It Works

The template imports the preamble, commands, and sections from `base/` in the same order as `base/main.tex`. Each application can override individual sections in its own folder.

---

## Getting Started

### Prerequisites

- **TeX distribution** — [MiKTeX](https://miktex.org) (Windows) or [TeX Live](https://tug.org/texlive/) (cross-platform)
- **pdflatex** — included with both distributions above

### Build the Base CV

```powershell
pwsh -File ./build.ps1
```

Run from the repository root with PowerShell 7.3+, `pdflatex`, and `pdfinfo`. Commit [the PDF](public/NguyenVanMinh_FullStack_CV.pdf) with the sources. When a push to `master` changes the base LaTeX files without updating the PDF, GitHub Actions builds and commits it.

The [CV website](https://nguyenvanminh.cv/NguyenVanMinh_FullStack_CV.pdf) and portfolio read the [published PDF](https://raw.githubusercontent.com/nvminh162/nguyenvanminh-cv-latex/master/public/NguyenVanMinh_FullStack_CV.pdf) at runtime. The GitHub profile refreshes its previews every six hours or when its Update README workflow runs manually. Keep application-specific PDFs under `position/`.

### Build the Position Template

```powershell
cd position/company-position-role
pdflatex main.tex
```

The PDF is saved to `position/company-position-role/main.pdf`.

---

## Creating a Role-Specific CV

1. Copy the template to a sibling folder named `<company>-<position>-<role>` in lowercase kebab-case.

    ```powershell
    Copy-Item -Recurse position/company-position-role position/acme-backend-developer-intern
    ```

2. Copy the sections you need to tailor from `base/sections/` into the new folder's `sections/`. For example, copy `header.tex` to update the job title.
3. In the new folder's `main.tex`, update each customized section's import to its local path, such as `\input{sections/header}`. Keep the imports from `base/` for the other sections.
4. Run `pdflatex main.tex` from the new folder.

---

## Using with Overleaf

1. Upload a ZIP containing the LaTeX source directories `base/` and `position/`.
2. Set the main document to `base/main.tex` or the desired `position/<company>-<position>-<role>/main.tex`.
3. Recompile.

> **Note:** Do not compile individual section files (e.g., `sections/projects.tex`) directly — they are fragments, not standalone documents.

---

## Author

<div align="center">

| Field | Value |
|---|---|
| **Name** | Nguyen Van Minh |
| **GitHub** | [@nvminh162](https://github.com/nvminh162) |
| **Website** | [nvminh162.id.vn](https://nvminh162.id.vn) |
| **Email** | [nvminh162@gmail.com](mailto:nvminh162@gmail.com) |

</div>

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**Built with ❤️ and LaTeX**

</div>
