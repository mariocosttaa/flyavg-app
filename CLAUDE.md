# flyavg-app

Web client of FlyAVG, the platform of the AVAGroup virtual airlines (TAAG Virtual and World Virtual). A SPA in
React 19, Vite, React Router 7, TypeScript strict and Tailwind CSS 4, fed by `flyavg-api`. This repository is
public: nothing private goes into code, docs or commits.

Skills of this repository, read before the matching work:

- `code-agent` (`flyavg-app-code`): before any code. `code-review` (`flyavg-app-review`): before every PR.
- `git-workflow` (`flyavg-git`): branches, commits, PRs, the task delivery flow.
- `promote-ticket` (`flyavg-promote`): `development` → `master`, and who decides each hop.
- `delivery`: version, CHANGELOG, release notes.
- `ui-copy`: any text a person reads (screen, error, email, mockup).
- `rasteia-board` and `rasteia`: every piece of work, on the Board of the project AVAGroup (key in `RASTEIA_KEY`).
- `pr-summary`: the summary of a feature or phase, in pt-PT.

## Commands

```bash
npm ci
git config core.hooksPath .githooks   # once per clone
npm run dev                # port 5173: portal on /, admin on /admin/, catalog on /catalog/
npm run test               # unit and component tests
npm run test:e2e           # Playwright, when a critical flow changes
npm run ci:local           # types, lint, format, unit tests, build: the pre-push hook runs it
npm run api:types          # after the API contract changes; needs ../flyavg-api
```

## Map

- `src/portal/`: landing, public pages and pilot area. `src/admin/`: the admin, a separate build.
- `src/catalog/`: design system catalog, only in development and staging builds.
- `src/shared/design-system/`: tokens, airline themes, components.
- `src/shared/i18n/locales/{pt,en}/`: every visible text.
- `src/shared/api/`: client and types generated from the contract, query hooks.
- `e2e/tests/`: Playwright. `deploy/`: nginx and security headers.

## Rules

1. Code, comments, commits, URLs and identifiers in en-US. What a person reads is in `pt` (pt-PT, formal) and
   `en`, always both, following the `ui-copy` skill.
2. Work starts from `development` on `<type>/AVG-<n>`, with the code of the Rasteia item and no description.
   Never commit straight to `master`.
3. `master` is production. It only receives `development`, by fast-forward and with Mário's "sim". No merge
   commits, no squash.
4. `main` is the old "coming soon" page, live today and apart from the app. Never branch from it, target it or
   promote into it. It is still the default branch on GitHub, so a fresh clone starts there: switch to `development`.
5. Conventional Commits. No AI trailers of any kind (Co-Authored-By, Generated-by, session links): the hooks
   refuse them. Author and committer are the owner, never the agent.
6. A ticket that changes behaviour bumps the version and adds an entry at the top of `CHANGELOG.md`.
7. Never print or commit secrets. `VITE_*` values end up in the bundle, so they are public.
8. Colors, sizes and spacing come from tokens. Components come from our design system, never from a library.
9. Admin code never reaches the portal bundle: the build fails if it does.

## Deploy

Coolify builds the Dockerfile of each branch. GitHub Actions never deploy.

| Branch        | Environment | Address          |
| ------------- | ----------- | ---------------- |
| `development` | dev         | `dev.flyavg.com` |
| `master`      | production  | `app.flyavg.com` |

The API goes first, the app after. On `master`, `release.yml` creates the tag and the GitHub Release.
