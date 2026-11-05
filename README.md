# Inxeoz Docs

Durable technical reference. Write each page for yourself in six months, with no memory
of the problem.

This site answers "how do I do this again". It holds steps, commands, and reference
data. It does not hold stories or opinions.

## Where the writing goes

| You want to write | Put it in |
|---|---|
| Steps, commands, or a fix that I must repeat | This site |
| What I did, felt, or learned on a day | Diary (`../2026-07-27-diary`) |
| A belief, question, or line that has no date | fuckeverybody.life (`../2026-10-01-fuckeverybody.life`) |

One text has one home. Do not copy a text to two sites. Split it by purpose:
the steps stay here, the story goes to the diary, the distilled line goes to
fuckeverybody.life.

## What goes here

- One task per page. Install, configure, fix, verify, compare.
- Exact commands, paths, file names, package names, and versions.
- Errors and their fixes.
- Reference tables and checklists.
- A check step with the expected output.

## What does not go here

- Personal stories, dates, feelings, trip reports, project updates. That is the diary.
- Undated beliefs, quotes, or opinions. That is fuckeverybody.life.
- Media lists, anime lists, comics, photo posts. That is the diary.
- A page with no steps and no reference data. If it has no procedure and no facts,
  it is not a docs page.
- A copy of a diary post. Link to the post instead.

Current topic folders: `android`, `ai`, `database`, `docker`, `frappe`, `git`,
`hugo`, `linux`, `math`, `networking`, `programming`, `python`, `react-native`,
`redis_in_arch`, `remote`, `rhel`, `testing`, `verification`, `virtualization`, `web`.

## Page model

One task per page. Put the page in the folder for its topic. Do not use the date in
the folder or file name.

````markdown
---
title: "Install X on Debian 12"
---

## What this does

One sentence.

## Before you start

- OS and version
- Packages or access that must exist first

## Steps

1. Run:

   ```bash
   command --with --flags
   ```

2. Run:

   ```bash
   next-command
   ```

## Check

```bash
verify-command
```

Expected: the line or state that shows success.

## If it fails

| Symptom | Cause | Fix |
|---|---|---|
| error text | reason | command or setting |
````

- Add `Tested with: <version>` when the steps depend on a version.
- Add a `date` only when the page is version specific. A normal reference page has no date.
- Put the condition before the command. "If the service is running, stop it:" then the command.
- Mark a destructive command with a warning line before it. Never hide `rm`, `dd`, `DROP`,
  `mkfs`, or a database restore in the middle of a step list.

## Writing rules

- Title is a task, not a topic. Write "Install Frappe on Debian 12", not "Frappe notes".
- One action per numbered step. Use the imperative form.
- Commands must run as written. Put placeholders in `<angle-brackets>`.
- Show the expected result after the command. The reader must know what success looks like.
- One page, one task. If the page passes 4000 words, split it and link the parts.
- Link related pages at the end. Do not use tags as the only link between pages.
- If the page describes one event, it is a diary post.

## Repo map

- `content/`: submodule `inxeoz/source`. Commit content there first, then bump the
  submodule pointer in this repo.
- `themes/spaceboy/`: theme submodule. Theme changes go in that repo, then bump the
  pointer here.
- `data/katex-cache.json` and `static/mermaid-cache/`: generated caches. They are
  committed. Rebuild them after you add math or a diagram.
- `public/`: built output. Do not edit.

## Preview and build

```bash
hugo server

npm run build:diagrams   # after adding Mermaid or KaTeX
npm run build            # production build, includes the caches
```

The build uses the `spaceboy` theme. Mermaid and KaTeX render at build time, so the
site has no runtime math or diagram script.

## Related sites

- Diary: `../2026-07-27-diary` (story, dates, media)
- fuckeverybody.life: `../2026-10-01-fuckeverybody.life` (undated beliefs)
