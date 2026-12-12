# TraNote

TraNote is a modern, Notion-inspired workspace for notes and documents — built with Next.js, React, Tailwind CSS, Clerk, Convex, Edge Store, and BlockNote.

> **Phase 1 — Website only.** TraNote currently ships as a responsive web application optimized for desktop and mobile browsers and deployable on Vercel. Native Android/iOS apps are planned for Phase 2.

## Features

* 🔐 Authentication using Clerk
* 📊 Real-time backend and database powered by Convex
* 🖼️ Image uploads using Edge Store
* 📝 Rich-text editing with the BlockNote editor
* 🙂 Emoji picker for page icons
* 🌲 Nested pages and hierarchies
* 🗑️ Archive, restore, and permanently delete pages
* 📢 Publish pages publicly and share them with others
* ⬅️ Adjustable, collapsible sidebar
* ✨ Responsive UI with light/dark mode (Tailwind + shadcn/ui)

## Tech Stack

| Layer      | Technology                                  |
| ---------- | ------------------------------------------- |
| Framework  | Next.js 13 (App Router), React 18           |
| Styling    | Tailwind CSS, shadcn/ui, next-themes        |
| Auth       | Clerk                                       |
| Backend/DB | Convex (real-time)                          |
| Editor     | BlockNote                                   |
| Uploads    | Edge Store                                  |

## Getting Started

### Prerequisites

* Node.js 18+ and npm
* A [Clerk](https://clerk.com) account (free tier is fine)
* A [Convex](https://convex.dev) account
* An [Edge Store](https://edgestore.dev) account

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/TraNote.git
cd TraNote
```

### 2. Install dependencies

```bash
npm install
```

### 3. Configure environment variables

Copy the example file and fill in your own keys:

```bash
cp .env.example .env.local
```

| Variable | Where to get it |
| --- | --- |
| `CONVEX_DEPLOYMENT` | Convex Dashboard → your project → Settings → Deployment |
| `NEXT_PUBLIC_CONVEX_URL` | Convex Dashboard → your project → Settings → URL (e.g. `https://<deployment>.convex.cloud`) |
| `NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY` | Clerk Dashboard → API Keys → Publishable key |
| `CLERK_SECRET_KEY` | Clerk Dashboard → API Keys → Secret key |
| `EDGE_STORE_ACCESS_KEY` | Edge Store Dashboard → your project → API keys |
| `EDGE_STORE_SECRET_KEY` | Edge Store Dashboard → your project → API keys |

> ⚠️ **Never commit real API keys or secrets to Git.** The `.env` and `.env*.local` files are listed in `.gitignore`.

### 4. Point Convex at YOUR Clerk instance

Open `convex/auth.config.js` and replace the `domain` value with your own Clerk
domain (Clerk Dashboard → API Keys → **Clerk Domain**, e.g.
`https://your-app.clerk.accounts.dev`). The shipped value belongs to the
original template author and will not work with your account.

### 5. Start Convex (backend)

```bash
npx convex dev
```

This syncs your schema/functions and prints your `CONVEX_DEPLOYMENT` and
`NEXT_PUBLIC_CONVEX_URL` values. Keep this terminal running.

### 6. Start the app

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

## Scripts

| Command         | Description              |
| --------------- | ------------------------ |
| `npm run dev`   | Start the dev server     |
| `npm run build` | Production build         |
| `npm start`     | Serve the production build |
| `npm run lint`  | Run ESLint               |

## Deploying to Vercel

1. Push the repository to your own GitHub account as a **public** repo named `TraNote`.
2. Go to [vercel.com/new](https://vercel.com/new) and import the `TraNote` repository.
3. Vercel auto-detects the Next.js project — no build settings changes needed
   (build command `npm run build`, output handled by Next.js).
4. Add the same environment variables from `.env.example` in
   **Project → Settings → Environment Variables** (Production + Preview).
5. Deploy. Make sure `NEXT_PUBLIC_CONVEX_URL` points to your production Convex
   deployment (run `npx convex deploy` once to deploy your functions).

## Project Structure

```
app/            Next.js App Router pages (marketing, main workspace, public preview, API)
components/     Shared UI components, editor, providers, modals
convex/         Convex backend: schema, documents functions, auth config
hooks/          React hooks (cover image, search, settings, origin, scroll)
lib/            Utilities (Edge Store client, cn helper)
public/         Static assets (TraNote logo, illustrations)
```

## Credits

TraNote is based on the open-source [sgbj/notion-clone](https://github.com/sgbj/notion-clone)
project, originally created by following the
[AntonioErdeljac/notion-clone-tutorial](https://github.com/AntonioErdeljac/notion-clone-tutorial).
All branding has been replaced with TraNote.
