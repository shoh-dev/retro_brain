# 🧠 RetroBrain – MVP Specification

## 1. Vision

**RetroBrain** is a gamified cognitive training app that helps users boost focus, memory, and problem-solving through quick, nostalgic mini-games.  
Each session lasts under 5 minutes and is designed for **daily use**, combining science-backed exercises with retro aesthetics.

---

## 2. MVP Objective

Deliver a **functional, fun, and data-driven prototype** that includes:

- User onboarding and profile tracking
- A small set of cognitive mini-games
- Daily training session (3 games)
- Local/offline storage with optional Supabase sync
- Simple analytics dashboard for progress visualization

---

## 3. Target Users

- Freelancers & developers seeking to improve focus.
- Students wanting to strengthen memory and logic.
- Adults looking for mindful breaks with light nostalgia.

---

## 4. MVP Scope (Functional Breakdown)

### ✅ Included

- Account creation (email + local)
- Profile screen with XP and progress stats
- Game library (3 games)
- Daily training flow
- Local leaderboard
- Analytics overview (basic charts)

### 🚫 Excluded (Post-MVP)

- Multiplayer or competitive mode
- Subscription system
- In-depth neuroscience-based adaptation
- Complex reward system
- Cloud sync and notifications

---

## 5. Core MVP Games

### 1. **Memory Matrix**

**Goal:** Memorize and recall flashing tiles on a grid.  
**Skills:** Visual memory, short-term recall.

**Prompt for AI UI generator:**

> Design a retro-style game screen called “Memory Matrix”. The screen shows a 4x4 grid of squares. At the start, several squares flash for 1 second. Then they disappear. The user must tap the same squares to recall them. Include a score counter at the top, level indicator, and a “Try Again” button after each round. Use vibrant 8-bit or neon pixel-art colors and a small retro sound toggle icon.

---

### 2. **Number Trail**

**Goal:** Tap numbers in correct order (ascending or descending).  
**Skills:** Attention, visual scanning.

**Prompt for AI UI generator:**

> Create a retro puzzle UI called “Number Trail”. The game board has 25 circular tiles with random numbers (1–25) placed randomly. The user must tap them in correct ascending order as fast as possible. Show a countdown timer, score, and combo streak at the top. Add an 80s-style pixel theme with glowing borders.

---

### 3. **Focus Flip**

**Goal:** Identify matching pairs by flipping cards quickly.  
**Skills:** Focus, working memory.

**Prompt for AI UI generator:**

> Design a retro “card flip” game UI named “Focus Flip”. Show 12 face-down cards arranged in 3 rows. When the user taps a card, it flips with a quick pixel animation. The goal is to find all matching pairs in the shortest time. Add a timer at the top, remaining pairs counter, and a retro “Well Done!” popup at the end with XP gained.

---

## 6. App Structure (Screens & Flow)

| Screen                   | Purpose                                      | Notes / Prompt                                                       |
| ------------------------ | -------------------------------------------- | -------------------------------------------------------------------- |
| **Splash Screen**        | Branding intro with logo animation           | “RetroBrain – Loading…” pixel animation. Neon grid background.       |
| **Onboarding**           | Quick slides showing purpose & game previews | 3 slides with illustrations, skip button.                            |
| **Auth Screen**          | Simple local login/signup                    | Minimal retro console UI with pixel input fields.                    |
| **Home Dashboard**       | Central hub for user progress and navigation | Show user avatar, XP level bar, daily goal, “Start Training” button. |
| **Game Library**         | List of all unlocked games                   | Grid of game cards with preview art.                                 |
| **Training Mode**        | Auto-start sequence of 3 games               | Progress bar between games, short rest screen.                       |
| **Game Screen**          | Actual playable game canvas                  | Custom per-game UI (see above).                                      |
| **Results Screen**       | After session summary                        | Show accuracy, time, XP, and progress chart.                         |
| **Profile/Stats Screen** | Charts for performance trends                | XP over time, best streaks, focus index.                             |
| **Settings**             | Sound toggle, theme (light/dark), data reset | Minimal retro-style toggles.                                         |

---

## 7. Database Schema (Simplified)

**Tables**

### `users`

| Column       | Type      | Description           |
| ------------ | --------- | --------------------- |
| id           | uuid      | Primary key           |
| username     | text      | Display name          |
| xp           | int       | User progress         |
| daily_streak | int       | Days trained in a row |
| created_at   | timestamp | Created date          |

### `games`

| Column      | Type      | Description      |
| ----------- | --------- | ---------------- |
| id          | uuid      | Primary key      |
| name        | text      | Game title       |
| description | text      | Game description |
| difficulty  | int       | 1–5 level scale  |
| created_at  | timestamp | Creation date    |

### `game_sessions`

| Column     | Type      | Description          |
| ---------- | --------- | -------------------- |
| id         | uuid      | Primary key          |
| user_id    | uuid      | FK → users.id        |
| game_id    | uuid      | FK → games.id        |
| score      | int       | Final score          |
| accuracy   | float     | Performance metric   |
| time_spent | int       | Seconds              |
| played_at  | timestamp | Timestamp of session |

---

## 8. Tech Stack

| Layer            | Tool                                         |
| ---------------- | -------------------------------------------- |
| Framework        | Flutter                                      |
| State Management | Riverpod / your custom package               |
| Database         | Supabase (optional local persistence first)  |
| Analytics        | Supabase + LocalStorage                      |
| Design           | Google Stitch (AI-generated + manual polish) |
| Sound            | Flame Audio / simple assets                  |

---

## 9. Development Phases

### 🏗️ Phase 1 – Core Structure

- App skeleton (routing + state)
- Local user data (XP, sessions)
- One game prototype (Memory Matrix)

### 🎮 Phase 2 – Add Remaining Games

- Implement Number Trail + Focus Flip
- Common game framework (start/pause/result events)

### 📊 Phase 3 – Dashboard + Stats

- Add progress chart & performance tracking
- Simple XP system & daily streak

### ✨ Phase 4 – UI Polish & Feedback

- Add retro pixel style, sounds, transitions
- Minor UX improvements

---

## 10. Future Roadmap (Post-MVP)

- **Game Expansion:** 10+ new cognitive exercises (reaction, logic, pattern).
- **Dynamic Difficulty:** AI adjusts challenge level based on performance.
- **Leaderboards:** Weekly global and friend-based rankings.
- **Subscription:** Premium users unlock more games and stats.
- **Neural Mode:** Personalized daily plan based on focus areas.
- **Web + Desktop versions:** Built with Flutter multiplatform.

---

## 11. Marketing Plan

| Channel                   | Action                                                        |
| ------------------------- | ------------------------------------------------------------- |
| **Reddit & IndieHackers** | Devlog + progress sharing                                     |
| **Twitter/X**             | “RetroBrain Dev Journey” series                               |
| **Product Hunt**          | MVP launch                                                    |
| **YouTube Shorts**        | 10s gameplay teasers                                          |
| **Subreddit Ads**         | Target productivity + ADHD communities                        |
| **App Store ASO**         | Keywords: “focus game”, “memory training”, “brain game retro” |

---

## 12. Summary

**RetroBrain MVP** delivers:

- 3 playable brain games
- Core progression system
- Fun retro aesthetic
- Data-driven foundation for future features

You’ll build the foundation for an **expandable mental fitness platform** with a nostalgic twist — something fun to develop and market solo, yet strong enough to grow into a profitable product.

---

**Next Step:**  
Start with one game (`Memory Matrix`) and connect it to the session database. Then build training flow + dashboard around it.
