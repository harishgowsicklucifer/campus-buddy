export type UserRole = 'student' | 'mentor' | 'admin';

export interface StudentProfile {
  id: string;
  full_name: string;
  email: string;
  department: string;
  year: number;
  target_role: string;
  skills: string[];
  interests: string[];
  github_username?: string;
  leetcode_username?: string;
}

export interface JobRecommendation {
  id: string;
  title: string;
  company: string;
  match_score: number;
  missing_skills: string[];
  roadmap_steps: string[];
}

export interface PeerOrMentorMatch {
  id: string;
  name: string;
  role: 'peer' | 'mentor';
  skills: string[];
  complementary_reason: string;
  match_score: number;
}

export interface LabBooking {
  id: string;
  lab_name: string;
  student_id: string;
  date: string;
  time_slot: string;
  purpose: string;
  status: 'pending' | 'approved' | 'rejected';
}

export interface InterviewFeedback {
  question: string;
  user_answer: string;
  score: number;
  strengths: string[];
  improvements: string[];
}

export interface CampusComplaint {
  id: string;
  student_id: string;
  category: 'IT & Wi-Fi' | 'Lab Equipment' | 'Hostel & Maintenance' | 'Other';
  description: string;
  image_url?: string;
  ai_priority?: 'Low' | 'Medium' | 'High';
  assigned_department?: string;
  status: 'open' | 'in_progress' | 'resolved';
  created_at: string;
}
