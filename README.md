# QuiZ — GATE CSE Practice

A lightweight, mobile-friendly question library for GATE CSE preparation.

## Current version

The first version is a static web app in `index.html`. It includes:

- Add MCQ, MSQ and NAT questions.
- Save and remove bookmarks with the heart button.
- A dedicated **My Bookmarks** view.
- Filter by question type, subject and source label.
- Search question text and metadata.
- Reveal or hide answers and explanations.
- Export the question library as a JSON backup.
- Store questions and bookmarks in the browser's local storage.

## Run it

Open `index.html` in a modern browser, or publish the repository with GitHub Pages.

No build tools or package installation are needed.

## Important data notes

- This version stores data in the browser where the app is opened. It does not yet sync between devices or browsers.
- Clearing that browser's site data can remove locally saved questions. Use **Export questions** regularly to keep a backup.
- The library starts empty. Add questions manually from your study material or ChatGPT quizzes.
- A question should only be labelled **Verified GATE PYQ** when its year/source has been checked. Otherwise keep it labelled **Practice question**.

## Planned improvements

- Import JSON backups.
- Cross-device sync and user accounts.
- Timed practice sessions and quiz scoring.
- Review history and subject-wise performance analytics.
