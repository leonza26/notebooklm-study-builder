# Domain Blueprints for Study Materials

Choose the matching blueprint based on the topic the user wants to learn:

## 1. Accounting, Tax & ERP (For Software Engineers)
- **Hook:** Explain why a simple `pemasukan` / `pengeluaran` table fails (credit invoices, down payments/DP, tax liability vs revenue, balance sheet integrity).
- **Core Concepts:** 5 Account Heads (`1xxx` Asset, `2xxx` Liability, `3xxx` Equity, `4xxx` Revenue, `5xxx/6xxx` COGS & Expenses), Normal Balance formula (`Asset + Expense = Liability + Equity + Revenue`).
- **Concrete Numbers:** Simulate at least 3–5 real transactions in IDR (e.g., Invoice with 11% PPN, DP 50%, Petty Cash expense, Credit purchase, Payroll + PPh 21).
- **Engineering Rules:** `DB::transaction()`, `SUM(debit) == SUM(credit)`, `DECIMAL(18,2)` or `BIGINT` (never `FLOAT`), immutable posted journals (use Reversal Journal instead of `DELETE`/`UPDATE`).
- **Tax/Coretax Focus (when applicable):** Separate DPP, PPN Keluaran (liability), PPN Masukan (tax asset/credit), PPh withholding, and export schema mapping for Coretax.

## 2. Backend Systems, Concurrency & Databases (Go, Laravel, Yii2, PostgreSQL)
- **Mental Model Bridge:** Map unfamiliar concepts directly to what the user already knows well (e.g., Laravel Middleware -> Gin Middleware; Eloquent -> ActiveRecord / SQL / GORM; PHP request lifecycle -> Go goroutines & channels).
- **Concurrency / Performance Focus:** Race conditions, row-level locking (`SELECT ... FOR UPDATE`), database indexing (B-Tree, composite, partial), N+1 prevention, and idempotency keys.
- **Concrete Code + Schema:** Show minimal, idiomatic code blocks alongside the SQL table impact.

## 3. Frontend & Architecture (React + TypeScript, Next.js)
- **Mental Model Bridge:** Contrast server-rendered MVC (Blade/Yii2 views) vs state-driven UI (`useState`, TanStack Query server cache, React Server Components vs Client Components).
- **Practical Focus:** Strict TypeScript interfaces for API responses, optimistic updates, form validation, and avoiding unnecessary re-renders.
