# 💰 Ledgerly — Personal Finance (Local Desktop App)

A **local-first personal finance desktop app**. Track accounts, income,
expenses, budgets, savings goals and reports — **100% offline, no account,
no cloud, no tracking**. All of your data is stored locally on your device.

![Platforms](https://img.shields.io/badge/platforms-Windows%20%7C%20macOS%20%7C%20Linux-blue)

## ✨ Features

| Area | What you can do |
|---|---|
| **Dashboard** | Net worth, monthly income/expenses/net, savings rate, account-type filter for the accounts/totals/charts, spending-by-category donut chart, budget & goal snapshots, recent transactions |
| **Transactions** | Add/edit/delete income, expenses and transfers between accounts; search + filter by type, category and account |
| **Accounts** | Checking, savings, credit card, investment, cash — balances update automatically from transactions; asset-allocation view |
| **Budgets** | Monthly limit per category with progress bars and over-budget warnings |
| **Savings goals** | Emergency fund, trips, big purchases — with progress and "add funds" |
| **Reports** | Filterable income vs. expenses and comparisons via a right-side filter card (account, account type, date period, income/expense, category), monthly trend, top spending/income, category breakdown |
| **Settings & Backup** | Export a full JSON backup, export CSV for spreadsheets, import a backup, restore demo data or start completely fresh |

## 🆕 Bills, imports, categories & comparisons

- **🔔 Recurring bills & reminders** (new **Bills & Recurring** page) — rent, subscriptions, paychecks and more, on weekly / biweekly / monthly / yearly / custom schedules. Get reminded 0–14 days before the due date (plus a dashboard reminder card and an on-launch alert), then **Pay / Skip / Pause** in one click, or turn on 🔁 **auto-post** and Ledgerly adds the transaction for you on the due date.
- **⬆ CSV import** — from Transactions or Settings. Detects *Date / Description / Amount* columns (also separate Debit/Credit columns, many bank formats and date formats), guesses categories from the description, then shows a **review-and-fix preview**: edit any row, untick mistakes, pick the account, skip duplicates, or reverse signs for credit-card statements — nothing is saved until you confirm. Categories that arrive in your CSV become custom categories automatically.
- **📄 PDF statement import** — built-in, fully offline text extraction (FlateDecode streams with positioned text) feeding the same preview, with *first/last amount column* and *most amounts are expenses/income* options, plus automatic payroll detection. Built-in templates automatically recognize Bank of America credit-card statements, Barclays and Bask Bank savings statements, Capital One / Discover card statements, Chase card statements, Citi, Comenity card statements, MSGCU checking statements, PNC card statements, Synchrony store-card statements, Huntington Bank Asterisk-Free Checking statements, Huntington Bank Mastercard statements, Huntington Bank mortgage statements, and Wells Fargo card statements (section-aware income/expense handling — including signed-amount and running-balance identification — and full wrapped descriptions). Password-protected statement PDFs that open without entering a password (such as Chase's) are decrypted automatically. Works with text-based statements; scanned/image-only PDFs contain no embedded text — use your bank's CSV download for those. Files never leave your device.
- **🏷️ Categories (built-in & custom)** — the Settings → Categories table lists built-in and custom categories together, with All/Custom/Built-in/Income/Expense filter buttons in the table header. **Duplicate** copies any category as a custom copy and opens it for editing; **Edit** changes its name, type (expense/income/both), icon, or colour (custom categories also have Delete). Renames propagate to transactions, budgets, recurring bills, learned merchants, pending suggestions, and the offline AI categorization rules (for example, renaming Groceries makes Trader Joe's/Kroger classify under the new name). Categories appear in transactions, budgets, bills, filters and imports; deleting a custom category safely remaps its transactions to the fallback category for their type. The internal Transfer category stays fixed.
- **🌿 Subcategories** — any category can have subcategories, stored as “Parent: Child” (for example `Auto: Insurance`, `Dining: Pizza`, `Utilities: Water`). Default subcategories seed on first run (Auto: Insurance/Parking; Dining: Fast Food/Pizza/Alcohol; Travel: Hotel/Airfare; Utilities: Water/Electric/Gas). Add your own with **+ Sub** on any category row in Settings → Categories; subcategory rows appear indented under their parent with Duplicate/Edit/Delete. Subcategories show grouped under their parent (optgroup) in transaction, budget, recurring-bill, import and suggestion dropdowns and in the Transactions/Reports category filters. Budgets, filters and reports for a parent include all its subcategories, while a subcategory budget/filter counts only that subcategory; breakdown charts list each subcategory separately. Renaming a parent renames its subcategories everywhere, and deleting a subcategory moves its transactions back to the parent. The car parent category is named **Auto** and the income category **Dividends / Interest** covers both dividends and interest; in v1.8.2 these were renamed from their earlier names (Transport, Dividends) with existing transactions, budgets, bills and learned merchants migrated automatically.
- **📈 Comparisons** (Reports) — the selected month vs. previous month, vs. the same month last year, and vs. your prior 3-month average for income, expenses and net (with % deltas); a 6- or 12-month trend chart/table; year-to-date totals; and per-category change vs. last month.
- **💳 Credit-card rewards** — the Accounts page detects your cards from their names (Amex Gold/Platinum, Chase Sapphire Preferred/Reserve, Freedom Unlimited (flat 1.5%) / Freedom Flex, Bank of America — including Customized Cash Rewards’ 3% category / 2% grocery & wholesale / 1% base structure, Citi Double Cash/Custom Cash, Capital One Venture/Venture X, Discover, Wells Fargo Active Cash, U.S. Bank Cash+, Amazon, Costco, Delta/United/Southwest and hotel cards, Apple Card…), matching on the account name and institution; any other credit card gets a generic rewards entry and shows known benefit highlights plus lifetime spend tracked on each card. Rates were checked against each issuer's own website (CreditCards.com is the backup source) — every rewards card shows a “Rewards checked … Verify at issuer” line with live source links (see `REWARDS-VERIFICATION.md`). Rename a card to its real name for tailored notes, and always confirm current terms in your issuer's app.
- **👁 Account focus & drill-downs** — click any account (dashboard list, account cards, or the allocation bar) to scope the dashboard, reports and transaction filters to just that account, with a clearable pill in the top bar (clicking again unfocuses). Cash-flow bars, donut slices/legend, budget rows, stat cards and report rows are clickable too, landing you in Transactions pre-filtered by month, income/expense, category and account. Transactions also gained a proper **Month filter** (follow the top picker, all time, or any of the last 12 months).
- **📊 Period filters (YTD / Previous Year / Full Year)** — Transactions gained quick-period chips and Month-dropdown presets: the picker's month, **Year to Date** (Jan 1 → today) and **Full Year** for the picker year, **Previous Year** in full, All Time, plus individual months. Presets anchor to the year selected in the top picker, and the dashboard has one-click shortcuts into the YTD and Previous Year views. Drill-downs still pin a single month without moving the picker.
- **🏦 Statement account verification** — accounts carry an **Institution** and **Last 4 digits** (the Add Account tool includes both; pasting a full number keeps only the last 4, and typing a name like “Bank of America Checking” auto-fills the institution). On CSV/PDF import, Ledgerly detects the statement's account ending (from account-number lines, account columns, or the filename) and matches it against your accounts: a match pre-selects that account with a ✓ Verified note in the preview, while no match opens the Add Account tool pre-filled from the statement (name, institution guess, type, last 4 — all editable) and continues straight into the import preview once saved. Cancelling aborts the import.
- **📈 Account rates & loan details** — Savings accounts can store an **APY**; credit cards store **APR** and **credit limit** (with utilization shown on the card); loans store **APR**, **term (months)**, and **minimum payment**. The extra fields appear only for the matching account type in Add/Edit Account, and changing an account’s type keeps only the fields relevant to the new type.
- **🤖 AI categorizer agents** (new **AI Categorizer** page) — a team of local agents (Merchant Memory, Brand Alias, Keyword, History Pattern, Account Context, plus a Supervisor arbiter) votes on the category of every transaction and produces a confidence score. At/above your auto-apply threshold (default 85%) the category is applied automatically, including during CSV/PDF statement imports; below it, the suggestion is queued for your confirmation with the agents' reasoning. Confirming, correcting, or manually entering a category teaches the Merchant Memory, so the same merchant is recognised next statement — the more you confirm, the more it auto-applies. Includes a full scan of existing transactions, per-merchant memory you can inspect/forget/reset, and an activity log. Everything runs on-device; no data is sent to any AI service.


Sample data is loaded on first run (6 months of realistic transactions) so
you can explore right away — clear it any time in **Settings → Demo Data**.

## 🚀 Run it

### Option A — As a desktop app (recommended)

Requires [Node.js](https://nodejs.org/) (LTS).

```bash
cd personal-finance-app
npm install     # one-time: installs Electron
npm start       # launches the Ledgerly desktop window
```

> **Prebuilt portable Windows app:** if you received `Ledgerly-Windows-Portable.zip`, extract it anywhere and double-click `Ledgerly.exe` — no Node.js or installation needed (keep all the extracted files together; they're one app). Right-click `Ledgerly.exe` → Send to → Desktop to make a shortcut.

On Windows you can also double-click **`start.bat`**, or on macOS/Linux run
**`./start.sh`** — both install dependencies on first run and launch the app.

### Option B — In your browser, locally

```bash
# in the personal-finance-app folder, either:
python3 -m http.server 8000
# then open http://localhost:8000
```

…or simply open `index.html` directly in any modern browser. No build step,
no server, no internet connection needed.

### Build installable apps (.exe / .dmg / AppImage)

```bash
npm install
npm run build        # builds for your current OS into ./dist
npm run build:win    # Windows installer (NSIS)
npm run build:mac    # macOS disk image
npm run build:linux  # Linux AppImage
```

## 🔒 Where is my data stored?

- **Desktop (Electron) / browser:** in the app's local storage
  (`localStorage`, key `ledgerly_finance_v1`) inside your user profile on
  this computer. Nothing is ever sent over the network — the app makes
  **zero network requests**.
- **Backups:** use **Settings → Export backup (JSON)** to download a full
  copy. Import it any time to restore or move to another machine.

## 📁 Project structure

```
personal-finance-app/
├── index.html      ← the entire app (UI + logic, zero dependencies, works offline)
├── main.js         ← Electron main process (creates the desktop window)
├── preload.js      ← secure Electron bridge
├── package.json    ← Electron + packaging config
├── start.sh / start.bat
└── README.md
```

## 🛠 Customising

- **Categories:** edit the `CATEGORIES`, `INCOME_CATS` and `EXPENSE_CATS`
  objects near the top of the `<script>` in `index.html` — add your own
  with an emoji icon and colour.
- **Demo data:** generated by `seedState()` in `index.html`.
- **Currency:** change it in **Settings** (symbol supports $, €, £, ¥, ₹…).

## 📄 License

MIT — free to use, modify and distribute.
