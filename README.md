# CampusX — AI-Powered Smart Campus (Galgotias University)

> **"One AI. One Campus. Everything Connected."**

CampusX is a unified smart campus startup prototype crafted for Galgotias University, featuring Three.js 3D experiences, GSAP choreography, Lottie animations, KaTeX mathematical problem-solving, and a Supabase-ready data architecture.

## Core Highlights

- **Interactive 3D Login Experience (`LoginBoyScene.tsx`)**: Articulated Three.js character walks in, waves, pulls the glowing dark glassmorphic login portal into position, and greets the student.
- **Interactive 3D Galgotias Campus Twin (`Campus3DView.tsx`)**: OrbitControls + GSAP fly-to landmarks (Tech Mahindra Red Stallion Atrium, Reception Desk #1, Tiered Wooden Library Amphitheater, Computer Lab 4, Palm Promenade & Night Plaza) with Day/Night lighting and video reference stills.
- **7 Smart Modules**:
  1. **AI Campus & Multi-Subject Study Assistant**: Campus navigation + live symbolic Math/Calculus solver (KaTeX), Physics/BEDE, Chemistry, CS/Coding & Cybersecurity tutor + Voice Input.
  2. **AI Lost & Found**: Image upload + Canvas pixel/color + semantic similarity matcher with side-by-side visual comparison.
  3. **CampusSOS**: Simulated emergency beacon, confirmation modal, tactical campus map & live Admin Console sync.
  4. **ScamShield**: Heuristic phishing & URL analyzer with SVG risk meter, highlighted suspicious phrases & cyber cell reporting.
  5. **SkillSwap**: Peer skill matching with live Skill Credits economy.
  6. **EcoPoints**: Sustainability action logger, badge progression & campus leaderboard.
  7. **Smart Queue**: Real-time wall-clock & simulated live turnstile telemetry across 5 campus zones + student crowd reporting.
- **Admin Command Console**: Pinned live Emergency Alert Panel, interactive analytics, ScamShield threat queue & Lost & Found verification.

## Quick Start

```bash
npm install
npm run dev
```

To connect a live Supabase backend later, copy `.env.example` to `.env`, populate `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`, and run `supabase/schema.sql` inside your Supabase SQL Editor.
