---
name: delivery
description: Version number, CHANGELOG, release notes and the tag of a FlyAVG delivery (flyavg-api and flyavg-app). Use whenever a change is being closed or versioned, before its PR to development, and when a version goes to master.
---

# Delivery

What a version carries. How it moves is in the sibling skills, which win where they say more: `flyavg-git`
(branches, commits, the task delivery flow) and `flyavg-promote` (`development` → `master`, who decides each
hop). This file is the same in flyavg-api and flyavg-app.

Nothing reaches `development` without the review of the repository's review skill, done by a separate agent.

## Which number to bump

A ticket that changes behaviour bumps the version once, by the biggest change in it. Skills, docs, tests and CI
alone do not bump.

| Change | Bump |
|---|---|
| Fix, text, style, dependency | patch |
| New feature, new endpoint, additive migration | minor |
| Only when Mário asks for it in words | major |

Always three parts (1.0.0). A breaking change is a minor whose notes say what changes, until he asks for a major.

## Steps

1. Read the version on `origin/development`, then bump: `npm version <type> --no-git-tag-version`.
2. Add the entry at the top of `CHANGELOG.md` and write `releases/vX.Y.Z.md`. Create them if they do not exist.
3. In flyavg-api, run `npm run openapi:export`: the version stamps the contract.
4. Commit it on its own, as the ticket's last commit: `chore(AVG-<n>): bump version to X.Y.Z`.
5. Run the local gate (`npm run ci:local`) and the e2e tests of the touched area. Never publish with known red tests.
6. Integrate into `development` and promote with `flyavg-promote`. Every move to `master` needs Mário's "sim".
7. On `master`, the `release.yml` Action creates the tag and the Release from `releases/vX.Y.Z.md`. Cloud
   sessions cannot create tags.
8. Wait for the Coolify deploy in the background, run migrations with his "sim", and confirm the live version.
9. Review what is live against what was asked. Report what is missing; he decides patch now or backlog.

With an API and an app, every step is API first, app after. Migrations are additive, and startup code never
reads a column that the same delivery adds: the new container starts before the migration runs.

If the product announces its changes to its users, the announcement is ready before the deploy and goes
live with it.

## CHANGELOG

pt-PT, short, for the people who use the product. Newest first. Only the sections that have content: Novo,
Alterado, Corrigido, Removido, Segurança.

```markdown
## [1.2.0] - 2027-01-15

### Novo
- Tarefas com até 500 requisitos.

### Corrigido
- A janela de requisitos já não perde a pesquisa ao mudar de página.
```

## Release notes

```markdown
# <Product> vX.Y.Z

**Data:** AAAA-MM-DD

Uma ou duas frases sobre o que esta versão traz.

## Novidades

- **Abertura a negrito.** Frase completa sobre o que a pessoa passa a poder fazer.

## Correções e melhorias

- **Abertura.** O que estava mal e como fica.

## Depois do deploy

1. Migrações, variáveis novas e comandos exatos, por ordem.

## Referências (interno)

- Commits, migrações e decisões.
```

- Use the names the screen shows. No dashes, no internal codes outside Referências.
- Never promise more than the code does: "passam a ficar registadas X e Y", never "tudo fica registado".
- A published tag never moves.
