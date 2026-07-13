# CISM Exam Simulator

A self-contained, single-page web app for practicing CISM (Certified Information Security Manager) exam questions. No backend, no build step — just open `index.html`.

**Live demo:** https://cism.pplx.app

## Features

### Practice mode
- Work through the full question bank (999 questions across 4 CISM domains).
- Filter by domain, optionally shuffle.
- Submit each question to instantly reveal the correct answer with a per-option justification.
- Running score with overall percentage.
- Flag questions for review, and export flagged questions to PDF.
- Keyboard shortcuts: `A–D` to choose, `Enter` to submit, `→` next, `F` to flag.

### Mock Exam mode
- Full-length timed exam following the CISM blueprint weighting:
  - Domain 1 — Information Security Governance: **17%** (26 questions)
  - Domain 2 — Information Risk Management: **20%** (30 questions)
  - Domain 3 — Information Security Program Development & Management: **33%** (49 questions)
  - Domain 4 — Incident Management: **30%** (45 questions)
- **150 questions**, randomly drawn each attempt.
- **4-hour countdown timer** (auto-submits when time expires).
- Answers hidden until you finish; question navigator palette shows answered/flagged/current status.
- Results screen with scaled score out of 800, PASS/FAIL badge (pass mark 450), per-domain breakdown bars, and full answer review.

## Files

| File | Description |
| --- | --- |
| `index.html` | The entire application (HTML, CSS, and JavaScript). |
| `questions.json` | The question bank — 999 questions with options, answers, and justifications. |

## Running locally

Because the app fetches `questions.json`, serve it over HTTP rather than opening the file directly:

```bash
python3 -m http.server 8000
# then open http://localhost:8000
```

## Running with Docker

The app ships as a lightweight nginx-based container.

### Using Docker directly

```bash
# Build the image
docker build -t exam-simulator .

# Run the container (maps host port 8080 -> container port 80)
docker run -d -p 8080:80 --name exam-simulator exam-simulator

# Open http://localhost:8080
```

### Using Docker Compose

```bash
docker compose up -d
# Open http://localhost:8080

# Stop and remove
docker compose down
```

The container serves the static app via nginx on port 80 and includes a built-in healthcheck.

## Notes

- All state is in-memory only — progress is not saved between page reloads.
- The question bank is for study/practice purposes.
