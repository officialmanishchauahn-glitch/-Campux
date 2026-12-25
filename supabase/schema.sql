-- CampusX Supabase Schema (PostgreSQL + Row Level Security Ready)
-- Suggested tables matching CampusX unified smart campus architecture

create extension if not exists "uuid-ossp";

create table if not exists public.users (
  id uuid primary key default uuid_generate_v4(),
  name text not null,
  email text unique not null,
  student_id text unique not null,
  role text not null default 'student' check (role in ('student', 'admin')),
  department text default 'Computer Science & Engineering',
  year text default 'B.Tech 3rd Year',
  eco_points integer not null default 320,
  skill_credits integer not null default 60,
  badges text[] default array['Eco Starter'],
  created_at timestamptz not null default now()
);

create table if not exists public.lost_items (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references public.users(id) on delete set null,
  item_name text not null,
  category text not null,
  description text,
  location text not null,
  date text not null,
  time text not null,
  image_url text,
  ai_detected_label text,
  dominant_color text,
  status text not null default 'Lost' check (status in ('Lost', 'Claimed')),
  created_at timestamptz not null default now()
);

create table if not exists public.found_items (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references public.users(id) on delete set null,
  item_name text not null,
  category text not null,
  description text,
  location text not null,
  date text not null,
  time text not null,
  image_url text,
  ai_detected_label text,
  dominant_color text,
  status text not null default 'Found' check (status in ('Found', 'Claimed')),
  created_at timestamptz not null default now()
);

create table if not exists public.emergency_alerts (
  id uuid primary key default uuid_generate_v4(),
  alert_code text not null,
  user_id uuid references public.users(id) on delete set null,
  student_name text not null,
  student_id text not null,
  incident_type text not null,
  location text not null,
  coord_x numeric not null default 50,
  coord_y numeric not null default 50,
  status text not null default 'ACTIVE' check (status in ('ACTIVE', 'DISPATCHED', 'RESOLVED')),
  security_unit text default 'Guard Unit Alpha',
  eta_minutes integer default 2,
  created_at timestamptz not null default now()
);

create table if not exists public.skills (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references public.users(id) on delete cascade,
  teach_skills text[] not null default '{}',
  learn_skills text[] not null default '{}',
  rating numeric(2,1) default 4.8,
  updated_at timestamptz not null default now()
);

create table if not exists public.skill_matches (
  id uuid primary key default uuid_generate_v4(),
  requester_id uuid references public.users(id) on delete cascade,
  peer_id uuid references public.users(id) on delete cascade,
  skill_offered text not null,
  skill_requested text not null,
  credits_delta integer not null,
  status text not null default 'Pending' check (status in ('Pending', 'Accepted', 'Completed')),
  created_at timestamptz not null default now()
);

create table if not exists public.scam_reports (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references public.users(id) on delete set null,
  channel text not null check (channel in ('SMS', 'WhatsApp', 'Email', 'URL')),
  content text not null,
  risk_level text not null check (risk_level in ('LOW', 'MEDIUM', 'HIGH')),
  risk_score integer not null,
  summary text not null,
  suspicious_phrases text[] default '{}',
  suspicious_links text[] default '{}',
  recommended_action text,
  created_at timestamptz not null default now()
);

create table if not exists public.eco_points (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references public.users(id) on delete cascade,
  activity_type text not null,
  points_earned integer not null,
  description text,
  created_at timestamptz not null default now()
);

create table if not exists public.queue_reports (
  id uuid primary key default uuid_generate_v4(),
  location_id text not null,
  location_name text not null,
  crowd_level text not null check (crowd_level in ('Low', 'Moderate', 'High')),
  wait_minutes integer not null,
  occupancy_count integer not null,
  reported_by uuid references public.users(id) on delete set null,
  created_at timestamptz not null default now()
);

create table if not exists public.campus_events (
  id uuid primary key default uuid_generate_v4(),
  title text not null,
  club text not null,
  location text not null,
  date_label text not null,
  time_label text not null,
  category text not null,
  seats_left integer default 40
);

create table if not exists public.notifications (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references public.users(id) on delete cascade,
  title text not null,
  message text not null,
  type text not null default 'info',
  read boolean not null default false,
  created_at timestamptz not null default now()
);
