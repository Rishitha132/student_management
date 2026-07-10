# AI-Based Internship & Career Recommendation Engine

This project brings the **Node.js + React + MongoDB** vision from `project_details.docx` to life using the datasets shipped in `data/`. We load the LinkedIn job postings set, surface metrics, and pair resume/skill snippets with the same keywords so students can explore internships and remote roles with confidence.

## Dataset coverage

- **Job postings:** `data/Job Postings Dataset/postings.csv` plus `job_details/*` and `company_details/*` describe 120K+ listings with salary, experience, and company metadata.
- **Resume profiles:** `data/UpdatedResumeDataSet/UpdatedResumeDataSet.csv` (skills, summary, category) pairs nicely with the company-side data for recommendations.
- **Sampling note:** The backend streams the full postings file but keeps a ~6K row sample in-memory so the API stays responsive; the metrics still summarize every row.
- **Verification:** Run `npm run verify-data` inside `backend` to confirm the expected job count, salary range, and top skills.

## Backend (Express API)

1. `cd backend`
2. `npm install`
3. `npm run verify-data` *(optional — prints metrics from the CSVs)*
4. `npm start`

The API exposes:

- `GET /api/jobs?limit=60&search=&remote=` — returns listings with optional keyword filtering.
- `GET /api/metrics` — returns dataset statistics (remote share, average normalized salary, top skills/locations).
- `POST /api/recommend` — body `{ text }` returns jobs whose keyword tokens overlap with the submitted resume or skill list; a `matchScore` is attached and is powered by a TF-IDF model from the `natural` package plus remote/salary boosts.
- `POST /api/recommend/upload` — attach a `resume` file (PDF, DOCX, or TXT) and the same TF-IDF scoring logic analyzes the extracted text to generate recommendations.

## Frontend (React + Vite)

1. `cd frontend`
2. `npm install`
3. `npm run dev`

The UI refreshes the job feed, displays the metrics grid, and lets you paste a resume snippet to trigger recommendations. It also documents which data sources are being consumed and references `project_details.docx`.
The recommendation card now includes a resume upload control so learners can drop a PDF/DOCX/TXT and get instantly ranked internship matches.

Set `VITE_API_BASE_URL` (defaults to `http://localhost:4000`) before running if the backend is hosted elsewhere.

## Running everything together

1. Start both services via the helper (`run-dev.bat`) or manually (`backend: npm start`; `frontend: npm run dev`). The helper opens two consoles so you don't need to copy/paste URLs.
2. Once both servers are running, point `VITE_API_BASE_URL` (defaults to `http://localhost:4000`) in the frontend if you ever host the backend elsewhere.
3. Use the recommendation form to paste skills/resume text and explore the generated job cards.

## Next steps

- Add MongoDB persistence if you want to store user sessions or favorite jobs.
- Extend the recommendation endpoint with NLP embeddings for deeper matches.

