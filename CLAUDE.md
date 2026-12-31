# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

@AGENTS.md

## Project

Arcade Vault — an online gaming platform where users play retro canvas games and compete for points on per-game leaderboards. UI copy is in Spanish; code and comments are in English.

## Commands

```bash
npm install          # required first: AGENTS.md points to docs inside node_modules
npm run dev          # dev server (port 3000)
npm run build        # production build, also the type check
npm run lint         # ESLint
npm run format       # Prettier (write)
npm run format:check # Prettier (check only)
```

No test runner is configured. Verify changes with `npm run build` and `npm run lint`, then in the browser.

## Stack

- **Next.js 16.2.6**, App Router only — read `node_modules/next/dist/docs/` before writing Next.js code; APIs differ from training data (e.g. `params` and `cookies()` are async)
- **React 19.2.4**, **TypeScript** (strict), import alias `@/*` → repo root
- **Tailwind CSS v4** via `@tailwindcss/postcss`, though the UI is mostly custom classes in `app/globals.css`
- **Supabase** (`@supabase/ssr`, `@supabase/supabase-js`) — games catalog and scores
- **Resend** — contact form email

## Routes

| Route                   | Purpose                                                                                                                         |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| `/`                     | Landing page, previews up to 6 games from Supabase                                                                              |
| `/games`                | Library; server fetch, `GamesGrid.tsx` handles client-side filtering                                                            |
| `/games/[id]`           | Game detail and top 10 leaderboard; 404 if the id is not in `games`                                                             |
| `/games/<game-id>/play` | Real games (Arkanoid, Tetris, Snake, Asteroids and more), one static route each; full list in `references/implemented-games.md` |
| `/games/[id]/play`      | Fallback mock with a simulated score; it never saves to Supabase                                                                |
| `/hall-of-fame`         | Top 12 per game; first tab loads on the server, the rest in the client                                                          |
| `/about`                | About page and contact form                                                                                                     |
| `/auth`                 | Visual only, see Known gaps                                                                                                     |
| `POST /api/contact`     | Sends the contact form through Resend                                                                                           |

## Architecture

- Server Components by default; add `"use client"` only when needed.
- `lib/supabase/server.ts` — async `createClient()` for Server Components and Route Handlers. `lib/supabase/client.ts` — `createClient()` for client components. Do not mix them.
- `lib/supabase/types.ts` — hand-written `GameRow` and `ScoreRow`; update them whenever the schema changes.
- `app/context/UserContext.tsx` — `useUser()` exposes a nickname stored in `localStorage`, not a real session.
- `components/Nav.tsx` — shared navigation. `components/games/` — one canvas component per game.
- `app/globals.css` — design tokens (`--cyan`, `--magenta`, `--pixel`, `--mono`…) and all screen styles. Reuse them before adding new ones.
- `references/` — original prototypes and game sources to port from. Read-only reference, not part of the app, except `implemented-games.md` and `game-suggestions-todo.md`, which are kept up to date.

### Data model

- `games`: `id` (text PK, also the URL segment), `title`, `short`, `long`, `cat` (`ARCADE` | `PUZZLE` | `SHOOTER`), `cover` (a `.cover-*` class in `globals.css`), `color` (`cyan` | `magenta` | `yellow` | `green`), `created_at`
- `scores`: `id` (uuid), `game_id` (FK → `games.id`), `player_name`, `score`, `user_id` (always `null` for now), `created_at`

The best score is derived from `scores`, never stored. Every schema or catalog change, including the row for a new game, is a file in `supabase/migrations/`, named after the version applied to the remote database. The private `archive` schema keeps the games and scores from before the 06 sync.

### Game pattern

- Each game is a client component taking `paused`, `onScoreChange`, `onLivesChange`, `onLevelChange` and `onGameOver(finalScore)`. Tetris also takes a skin.
- The loop and state live in `useEffect` and refs; clean up listeners and animation frames on unmount.
- The play page loads it with `dynamic(..., { ssr: false })`, owns the HUD, pause and game-over modal, and restarts by changing the component `key`.
- Saving inserts into `scores` with the browser client and remembers the name in `localStorage` (`av_player_name`).
- `references/implemented-games.md` is the list of implemented games. Read it instead of assuming which games exist, and do not list them in this file.
- A new game needs a component, a static `play` route, a row in `games` (through a migration) and a row in `references/implemented-games.md`. The library, detail page and hall of fame then pick it up automatically.

## Spec Driven Design

If the next game is not decided yet, start with the `game-planner` agent (see Agents).

Features start as a spec in `specs/NN-slug.md`, written in Spanish, with a state: `Borrador` → `Aprobado` → `Implementado`. Only the user approves a spec.

1. `/spec <description>` — write a general spec, or `/add-game <reference folder or description>` for a new game
2. The user reviews it and sets it to `Aprobado`
3. `/spec-impl NN` — creates branch `spec-NN-slug` and implements step by step, pausing for review

Implement what the spec says; anything out of scope goes into a new spec. Read the relevant spec before changing an existing feature.

## Skills

- **`/frontend-design`** — always use it when designing user interface. Installed at user level, not in this repo.
- **`/spec`**, **`/spec-impl`** — from `npx skills@latest add Klerith/fernando-skills`; source in `.agents/skills/`, pinned in `skills-lock.json`. `.claude/skills/` links to them with symlinks, which become plain text files on Windows when `core.symlinks` is `false`.
- **`/add-game`** — project skill in `.claude/skills/add-game/`; it only produces the spec, never code.

These three spec skills can only be invoked by the user.

## Agents

- **`game-planner`** — project agent in `.claude/agents/game-planner.md`. It decides which game to add next, or whether a given game fits the platform, using the catalog, the scores in Supabase and web research. It never writes code or specs.
  - Records every suggestion and its status in `references/game-suggestions-todo.md`. Only the user accepts or rejects a game.
  - Keeps its memory in `.claude/agent-memory/game-planner/`, committed to the repo. Tell the agent about a decision instead of editing its memory by hand.
  - Ends with an `/add-game` command that the user runs to write the spec.

## Connections and tooling

- **Supabase MCP** (`.mcp.json`) — HTTP server scoped to this project; requires authenticating first.
- **Format hook** (`.claude/hooks/format-and-lint.sh`) — runs Prettier and ESLint after each edit. On Windows it exits without doing anything because `E:\...` paths never match its `/e/...` project path, so run `npm run format` and `npm run lint` manually there.
- **Playwright output** — `.playwright-mcp/` and `.playwright-screenshots/` are git-ignored; save browser captures there.

### Environment variables

Copy `.env.template` to `.env.local` (git-ignored; never commit or print its values).

- `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY` — required by both Supabase clients. Spec 04 calls the key `ANON_KEY`; the code uses `PUBLISHABLE_KEY`.
- `RESEND_API_KEY` — required by `/api/contact`
- `SUPABASE_DB_PASSWORD` — not read by the app

## Known gaps

- **No real authentication**: `/auth` accepts anything, and the Google and GitHub buttons do nothing.
- **Scores are not trusted**: RLS is on, and the public can only read both tables and insert into `scores` with a null `user_id`, but the browser still sends the score, so it can be faked. The play pages also ignore insert errors and show the score as saved.
- **Contact form**: sender and recipient are hardcoded in `app/api/contact/route.ts`.
- `app/data/*.ts` are empty leftovers from before Supabase; do not add data there.
