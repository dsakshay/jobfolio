# CLAUDE.md — Jobfolio

## Project Overview

**Jobfolio** is a mobile-first job search command center that helps job seekers stay organized, never miss a follow-up, and feel in control of their hunt. Think of it as a personal CRM for your job search.

This is a side project / personal venture. The goal is to build a polished MVP, ship to both iOS and Android, and grow it into a revenue-generating product over time.

**Creator context:** This is my first mobile app. I’m learning Flutter and Supabase as I build. I prefer clear explanations, step-by-step guidance, and code that’s well-commented. If I’m doing something the wrong way or there’s a better pattern, tell me — I’d rather learn the right approach now than refactor later.

-----

## Tech Stack

|Layer        |Technology                    |Notes                                      |
|-------------|------------------------------|-------------------------------------------|
|Frontend     |Flutter (Dart)                |Single codebase for iOS + Android          |
|State Mgmt   |Riverpod                      |Preferred over Provider/Bloc for simplicity|
|Backend      |Supabase (Postgres)           |Auth, database, storage, edge functions    |
|AI Features  |Anthropic Claude API          |Cover letter gen, interview prep (v2+)     |
|Storage      |Supabase Storage              |Resume/cover letter PDF uploads            |
|Notifications|Firebase Cloud Messaging (FCM)|Push notifications for reminders           |
|CI/CD        |GitHub Actions                |Automated builds and checks                |
|Analytics    |PostHog or Mixpanel           |User behavior and feature usage tracking   |

-----

## Project Structure

```
jobfolio/
├── lib/
│   ├── main.dart                  # App entry point
│   ├── app/
│   │   ├── router.dart            # GoRouter navigation setup
│   │   └── theme.dart             # App-wide theme and design tokens
│   ├── features/
│   │   ├── auth/                  # Login, signup, onboarding
│   │   ├── jobs/                  # Core job tracking (Kanban, list, detail)
│   │   ├── documents/             # Resume and cover letter management
│   │   ├── reminders/             # Follow-up reminders and notifications
│   │   ├── dashboard/             # Stats and overview screen
│   │   └── settings/              # User preferences, account, subscription
│   ├── models/                    # Data models (Job, Document, Reminder, etc.)
│   ├── services/                  # Supabase client, API services, notification service
│   ├── providers/                 # Riverpod providers
│   └── shared/                    # Shared widgets, utils, constants
├── supabase/
│   ├── migrations/                # SQL migration files
│   ├── functions/                 # Edge functions (AI features, scraping, etc.)
│   └── seed.sql                   # Test/dev seed data
├── test/                          # Unit and widget tests
├── assets/                        # Images, fonts, icons
├── android/
├── ios/
├── pubspec.yaml
└── README.md
```

-----

## Data Models (Core)

### Job

```
id: UUID (primary key)
user_id: UUID (foreign key → auth.users)
title: String (job title)
company: String
url: String? (link to original posting)
location: String?
salary_range: String? (free text like "$90k-$120k")
status: Enum → saved | applied | interviewing | offer | rejected | ghosted
applied_date: DateTime?
deadline: DateTime?
notes: String? (free-form notes)
resume_id: UUID? (foreign key → documents)
cover_letter_id: UUID? (foreign key → documents)
contact_name: String?
contact_email: String?
created_at: DateTime
updated_at: DateTime
```

### Document

```
id: UUID (primary key)
user_id: UUID (foreign key → auth.users)
name: String (e.g., "Software Engineer Resume v2")
type: Enum → resume | cover_letter | other
file_path: String (Supabase storage path)
created_at: DateTime
```

### Reminder

```
id: UUID (primary key)
user_id: UUID (foreign key → auth.users)
job_id: UUID (foreign key → jobs)
remind_at: DateTime
message: String
is_completed: Boolean (default false)
created_at: DateTime
```

-----

## Version Roadmap

### v1.0 — MVP (Target: 12 weeks)


[ ] Email/password auth + Google OAuth via Supabase Auth
[ ] Add jobs manually (title, company, link, notes, deadline)
[ ] Kanban board with drag-and-drop between stages
[ ] List view as alternative to Kanban
[ ] Job detail screen with all fields and notes
[ ] Attach resume/cover letter (PDF upload) per job
[ ] Follow-up reminders with local + push notifications
[ ] Dashboard with stats (total applied, interviews, response rate)
[ ] Clean, polished UI that feels native on both platforms
[ ] App store submission (iOS App Store + Google Play)


### v2.0 — Intelligence Layer


[ ] Auto-extract job details from a shared URL
[ ] AI cover letter generator (paste job description + select resume → draft)
[ ] Interview prep notes per company with suggested questions
[ ] Share sheet integration (share from browser → Jobfolio)
[ ] Dark mode


### v3.0 — Growth & Monetization


[ ] Freemium paywall (free: 10 jobs, Pro: unlimited + AI features)
[ ] AI interview coach (practice Q&A with feedback)
[ ] Salary research integration
[ ] Networking/contact tracker per company
[ ] Analytics insights (“you get more callbacks when you apply within 48hrs”)
[ ] Browser extension for desktop


-----

## Design Principles


**Mobile-first, always.** Every interaction should feel natural on a phone. No tiny buttons, no desktop patterns crammed into mobile.
**Calm over cluttered.** Job searching is stressful. The UI should feel organized, spacious, and encouraging — not overwhelming.
**Fast above all.** Every screen should load instantly. Optimistic UI updates. No spinners for basic operations.
**Empathy in the details.** The “Rejected” status shouldn’t feel punishing. The “Ghosted” status should feel validating. Small copy choices matter.
**Progressive disclosure.** Show only what’s needed. Advanced fields (salary, contact info, deadline) can be collapsed or revealed as needed.


-----

## Coding Conventions

### Dart / Flutter


Use `flutter_lints` or `very_good_analysis` for strict linting
Feature-first folder structure (not layer-first)
One widget per file — name the file after the widget
Use `const` constructors wherever possible
Prefer named parameters for widgets and functions
All Supabase calls go through service classes, never directly in widgets
Use Riverpod `AsyncValue` for loading/error/data states — no manual booleans
Write widget tests for every core screen, unit tests for services and models


### Supabase / SQL


Use Row Level Security (RLS) on every table — users should only access their own data
Write migrations for every schema change, never modify the DB manually in production
Use snake_case for table and column names
Always add `created_at` and `updated_at` timestamps


### Git


Branch naming: `feature/kanban-board`, `fix/reminder-notification`, `chore/update-deps`
Commit messages: concise, imperative mood (“Add job detail screen”, “Fix reminder timezone bug”)
PR into `main` — keep `main` always deployable
Tag releases: `v1.0.0`, `v1.1.0`, etc.


-----

## Claude Interaction Guidelines

When I ask Claude for help on this project:


**Assume the Jobfolio context.** If I ask about “the app” or “my project,” I mean Jobfolio.
**Explain the why, not just the what.** I’m learning Flutter — tell me why a pattern is preferred, not just how to implement it.
**Keep code production-quality.** Even though this is a side project, write code as if it’s going to production. Proper error handling, null safety, clean architecture.
**Flag potential issues early.** If I’m heading toward a design or architecture decision that will cause pain later, call it out now.
**Suggest tests.** When writing a feature, suggest what tests I should write alongside it.
**Be opinionated about UI/UX.** If a screen layout or flow could be better, say so. I want this to feel polished.
**Chunk large tasks.** If I ask for something big (like “build the Kanban board”), break it into smaller steps I can work through one at a time.
**Respect the roadmap.** Don’t suggest v3 features when I’m still building v1. Keep me focused on the current milestone.
**Use comments generously.** Since I’m learning, add inline comments explaining non-obvious Dart/Flutter patterns.


-----

## Key Decisions Log

Track important architectural and design decisions here as the project evolves.

|Date|Decision                      |Rationale                                                       |
|----|------------------------------|----------------------------------------------------------------|
|TBD |Chose Flutter + Supabase      |Cross-platform from day one, generous free tier, SQL flexibility|
|TBD |Chose Riverpod for state      |Simpler mental model than Bloc, better testability than Provider|
|TBD |Feature-first folder structure|Scales better as features grow, easier to find related code     |

-----

## Resources & References


[Flutter docs](https://docs.flutter.dev/)
[Supabase Flutter SDK](https://supabase.com/docs/reference/dart/introduction)
[Riverpod documentation](https://riverpod.dev/)
[Material 3 Design for Flutter](https://docs.flutter.dev/ui/design/material)
[Supabase Row Level Security guide](https://supabase.com/docs/guides/auth/row-level-security)
[Flutter app deployment — iOS](https://docs.flutter.dev/deployment/ios)
[Flutter app deployment — Android](https://docs.flutter.dev/deployment/android)

Git & GitHub Workflow
This project uses GitHub as the single source of truth. Code should be pushed regularly to keep the cloud repo up to date and to avoid losing work.
When to Commit
Commit after every meaningful unit of work. A good commit is one that leaves the app in a working state. Specifically:

After completing a feature or screen — e.g., "Add Job form," "Kanban board view"
After fixing a bug — one bug, one commit
After setting up infrastructure — e.g., "Configure Supabase auth," "Set up GoRouter"
After refactoring — if you restructure code without changing behavior, that's its own commit
After adding or updating a dependency — keep dependency changes isolated so they're easy to revert
Before switching context — if you're about to start a different feature, commit what you have first
At the end of every coding session — never close the laptop without committing and pushing

When NOT to Commit

Code that doesn't compile or has red errors — always run flutter analyze before committing
Half-written features with no clear stopping point — use git stash if you need to context-switch
Secrets, API keys, or .env files — these should be in .gitignore

Commit Message Format
Use short, imperative-mood messages. The format is:
<type>: <short description>
Types:

feat: — new feature or screen (e.g., feat: add job entry form with validation)
fix: — bug fix (e.g., fix: job status color not updating on drag)
setup: — infrastructure, config, or tooling (e.g., setup: configure Supabase auth)
refactor: — code restructuring with no behavior change (e.g., refactor: extract job card into separate widget)
style: — UI/styling changes only (e.g., style: update dashboard stat card spacing)
chore: — dependency updates, cleanup, docs (e.g., chore: update flutter_riverpod to 2.5.0)
test: — adding or updating tests (e.g., test: add unit tests for job model)

Branch Strategy
Keep it simple since this is a solo project:

main — always stable, always deployable. This is what gets built and shipped.
Feature branches — create a branch for each feature or significant piece of work. Name them descriptively: feature/kanban-board, feature/add-job-form, fix/reminder-timezone, setup/supabase-auth.
Whenever it seems like the code from the feature branch to main, commit with a message to let the user know that a PR needs to be raised and that merge needs to be done.
Delete feature branches after merging.

For small fixes or quick changes (< 30 minutes of work), committing directly to main is fine. Use feature branches for anything that takes more than a session to complete.
Push Cadence
Push to GitHub:

After every commit on main — no exceptions
At least once per coding session on feature branches — even if the work isn't done, push to keep a remote backup
Before any risky change — about to refactor something big? Push first so you have a safe point to return to

The rule is simple: if it's committed, it should be pushed. Local-only commits provide zero backup protection.
Pre-Push Checklist
Before pushing, always run:
bashflutter analyze     # Zero errors, zero warnings
flutter test        # All tests pass (once tests exist)
If either fails, fix the issues before pushing. Do not push broken code to main.
Tagging Releases
Tag milestones with semantic versioning:

v0.1.0 — project scaffold complete and compiling
v0.2.0 — first feature working end-to-end (e.g., add + list jobs)
v0.3.0 — Kanban board functional
v1.0.0 — MVP ready for public release

Create tags with:
bashgit tag -a v0.1.0 -m "Project scaffold with routing, theme, and models"
git push origin v0.1.0
Recovery Rules

Messed something up? Use git stash to save uncommitted work, git log --oneline to find the last good commit, and git reset --hard <commit> to go back. Since you're pushing regularly, the remote always has your last good state.
Need to undo the last commit? Use git reset --soft HEAD~1 to uncommit but keep your changes, then fix and recommit.
Never use git push --force on main unless you fully understand what you're reverting.
