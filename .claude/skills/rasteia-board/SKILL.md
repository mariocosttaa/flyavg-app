---
name: rasteia-board
description: Track every piece of work on the Rasteia Board like a member of the team. Use when starting, moving or finishing any bug, feature or task, and before naming a branch. Needs the rasteia skill and a Code Mode key.
---

# Work on the Rasteia Board

The `rasteia` skill explains how to call Rasteia. This one says what to do there. The key is in `RASTEIA_KEY`
and the project is **AVAGroup**, with codes `AVG-<n>`. Never print the key. Without the key, say so and go on with
the work that does not need the Board. Subtasks, branches and the ticket folder follow `flyavg-git`.

## First time in a project

One program reads and returns: the project id (`/projects`), its `modules`, the columns
(`/projects/{id}/board/columns`) and the team (`/projects/{id}/members`), where your own user id is. Note them
in the project memory. Ids belong to one project: never reuse those of another. Column names differ between
projects, so choose them by `category` (`todo`, `in_progress`, `review`, `done`).

## For each piece of work

1. **Look for it first.** Another round of the same thing goes into the description of the item that exists,
   never into a new item.
2. **Create it** with the whole context: what happens, how to reproduce it, what is expected, where it is in
   the code. Title in pt-PT, Title Case. Its code (such as `ABC-12`) names the branch.
3. **Responsible**: yourself (`assigneeUserId`). Leave the evaluator empty unless Mário asks.
4. **Sprint**: add it to the active one, when the project has the sprints module on.
5. **Relations**: link the minisites, related items and documents. Mentioning them in the text is not enough.
6. **Move it as the work really moves** (`POST /projects/{id}/board/move`): in progress when you start, done
   when it is delivered. Never evaluate your own work.

Work left for later becomes a pending item that another agent can pick up cold: what happens, why, how to
reproduce it, what is expected and how to test it.

## When Rasteia refuses

- 401: the key was revoked, expired, or ended with a password reset. Ask Mário for a new one.
- 403 on everything in a project: the agent has no place on that project's team, or the key does not
  include the project.
- 403 "Este módulo está desativado neste projeto.": skip that step, the project works without it.
- 403 on one action: the role or the key's level does not allow it. Say so; do not look for a way around.
