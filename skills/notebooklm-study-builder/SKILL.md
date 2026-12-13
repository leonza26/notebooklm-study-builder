---
name: notebooklm-study-builder
description: >-
  Generate structured, narrative-driven study materials (.md) optimized for Google NotebookLM
  Video Overview and Audio Overview, grounded in the user's real codebase/business domain, with
  optional sync to Google Docs/Drive for 1-click import into NotebookLM. Use whenever the user
  asks to create learning materials, study guides, roadmap modules, or NotebookLM sources.
---

# NotebookLM Study Builder

Turn complex engineering, business, accounting, tax, or system architecture topics into engaging,
video-ready Markdown sources tailored for **Google NotebookLM**.

## Workflow

### Step 1: Ground the Topic in Real Project Context
Before drafting, inspect the active workspace (`README.md`, `docs/`, database migrations, or key
controllers/models) so examples use **real business entities, currencies (Rp), and stack names**
instead of generic textbook examples.
- Check [references/domain-templates.md](references/domain-templates.md) for domain-specific structures
  (Accounting/Tax/Coretax, ERP/HRIS, Backend/Database, or Frontend/Architecture).

### Step 2: Structure for NotebookLM Video & Audio Flow
NotebookLM produces far clearer Video/Audio Overviews when the source follows a narrative arc:
1. **Hook & Real Problem:** Why the old/naive approach fails in real operations.
2. **Mental Model Bridge:** Connect the new topic to concepts the developer already knows (e.g., Laravel/Yii2, SQL relations).
3. **Concrete Simulation:** Step-by-step walkthrough with realistic numbers (e.g., IDR amounts, tax percentages, or request/response flow).
4. **Engineering & Database Translation:** Exact table schemas, foreign keys, data types (`DECIMAL(18,2)` / `BIGINT`), transaction boundaries, and edge-case guardrails.
5. **Anti-Bug / Audit Rules:** 3–5 non-negotiable engineering rules.
6. **3 Reflection Questions:** Short applied scenarios so NotebookLM reinforces understanding.

Write in clean Indonesian (keeping standard technical terms like *Double-Entry, Chart of Accounts, Concurrency, Middleware* clear and explained).

### Step 3: Save Locally & Optionally Sync to Google Drive/Docs
1. Save the `.md` file into the project's study/docs folder (e.g., `docs/erp-system/` or `docs/study/`) with sequential numbering (`01-materi-...md`, `02-materi-...md`, avoiding overwriting earlier lessons).
2. If the `gdocs` / `gdrive` skill is available and the user wants cloud import (or specifies a Drive folder), offer or run `gdocs mutate import-md` and move it to their Drive folder so they can click **Add Source -> Google Drive** directly in NotebookLM.

### Step 4: Provide a Ready-to-Paste NotebookLM Focus Prompt
Always end your reply with a tailored **Customize Prompt** from [references/notebooklm-prompts.md](references/notebooklm-prompts.md) so the user can paste it into NotebookLM's *Customize* box before generating the Video/Audio Overview.
