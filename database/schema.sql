-- Campus Buddy PostgreSQL Schema (Supabase)

CREATE TABLE student_profiles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  full_name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  department TEXT NOT NULL,
  year INT NOT NULL,
  target_role TEXT,
  skills TEXT[] DEFAULT '{}',
  interests TEXT[] DEFAULT '{}',
  github_username TEXT,
  leetcode_username TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE mentors (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  full_name TEXT NOT NULL,
  expertise TEXT[] DEFAULT '{}',
  department TEXT,
  available BOOLEAN DEFAULT TRUE
);

CREATE TABLE lab_bookings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  lab_name TEXT NOT NULL,
  student_id UUID REFERENCES student_profiles(id),
  booking_date DATE NOT NULL,
  time_slot TEXT NOT NULL,
  purpose TEXT NOT NULL,
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(lab_name, booking_date, time_slot)
);

CREATE TABLE complaints (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID REFERENCES student_profiles(id),
  category TEXT NOT NULL,
  description TEXT NOT NULL,
  image_url TEXT,
  ai_priority TEXT DEFAULT 'Medium',
  assigned_department TEXT,
  status TEXT DEFAULT 'open' CHECK (status IN ('open', 'in_progress', 'resolved')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);
