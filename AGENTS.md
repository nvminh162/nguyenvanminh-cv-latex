# Protect the public CV

- Keep the exact path `public/NguyenVanMinh_FullStack_CV.pdf`, including capitalization. The CV website, portfolio, and GitHub profile depend on it.
- Before deleting, moving, or renaming this file, even during cleanup or through a script, ask the user and wait for explicit approval for that specific change. Explain which links would break. A general request to build, update, or clean the repository does not grant approval.
- You may update the PDF contents at the same path without asking. Keep the existing file in place until the replacement has been validated.

# Building the CV

- Whenever you edit the content or layout under `base/` or the user asks for a CV build, run `pwsh -File ./build.ps1` from the repository root without waiting for a reminder.
- Build `base/main.tex` and publish the result only to `public/NguyenVanMinh_FullStack_CV.pdf`. Check the page count and visually inspect the result. If compilation fails, preserve the last good PDF and report the error.
- Keep generated PDFs out of `base/`. Never copy the public PDF into the portfolio, CV website, or GitHub profile repositories. When asked to commit, include the updated public PDF with the LaTeX sources.
- After a requested Base CV update builds successfully and the public PDF passes the page-count and visual checks, commit the CV source changes with the updated public PDF and push to `origin/master` without waiting for a separate request. Limit the commit to changes for that update.
- Build role-specific CVs inside their own `position/<company-position-role>/` directories. Keep them out of `public/` unless the user explicitly requests publication.
