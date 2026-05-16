export type UserRole = 'candidate' | 'employer'
export type EmploymentType = 'full_time' | 'part_time' | 'contract' | 'internship' | 'freelance'
export type ExperienceLevel = 'no_experience' | 'less_than_1_year' | '1_to_3_years' | '3_to_5_years' | '5_plus_years'
export type WorkFormat = 'office' | 'remote' | 'hybrid'
export type LanguageLevel = 'beginner' | 'elementary' | 'intermediate' | 'upper_intermediate' | 'advanced' | 'fluent' | 'native'
export type ApplicationStatus = 'pending' | 'viewed' | 'accepted' | 'rejected'

export interface Profile {
  id: string
  role: UserRole
  first_name: string
  last_name: string
  phone: string | null
  phone_verified: boolean
  avatar_url: string | null
  city: string | null
  created_at: string
  updated_at: string
}

export interface Company {
  id: string
  owner_id: string
  name: string
  description: string | null
  website: string | null
  logo_url: string | null
  industry: string | null
  employee_count: string | null
  city: string | null
  is_verified: boolean
  created_at: string
  updated_at: string
}

export interface JobCategory {
  id: string
  name_ro: string
  name_en: string
  slug: string
  parent_id: string | null
  created_at: string
}

export interface JobLocation {
  id: string
  name: string
  county: string | null
  is_remote: boolean
  created_at: string
}

export interface Job {
  id: string
  company_id: string
  category_id: string | null
  location_id: string | null
  title: string
  slug: string
  description: string
  requirements: string | null
  benefits: string | null
  salary_min: number | null
  salary_max: number | null
  salary_currency: string
  salary_period: string
  employment_type: EmploymentType
  experience_level: ExperienceLevel
  work_format: WorkFormat
  is_published: boolean
  is_free_listing: boolean
  published_at: string | null
  expires_at: string | null
  views_count: number
  created_at: string
  updated_at: string
}

export interface Skill {
  id: string
  name: string
  created_at: string
}

export interface Language {
  id: string
  name_ro: string
  name_en: string
  code: string
  created_at: string
}

export interface EducationLevel {
  id: string
  name_ro: string
  name_en: string
  sort_order: number
  created_at: string
}

export interface Resume {
  id: string
  user_id: string
  title: string
  desired_positions: string | null
  employment_type: EmploymentType | null
  work_format: WorkFormat | null
  birth_year: number | null
  city: string | null
  about_me: string | null
  photo_url: string | null
  is_published: boolean
  is_hidden: boolean
  last_updated_at: string
  created_at: string
  updated_at: string
}

export interface WorkExperience {
  id: string
  resume_id: string
  position: string
  company_name: string
  company_industry: string | null
  city: string | null
  start_date: string
  end_date: string | null
  is_current: boolean
  description: string | null
  sort_order: number
  created_at: string
}

export interface Education {
  id: string
  resume_id: string
  institution: string
  specialization: string | null
  education_level_id: string | null
  city: string | null
  start_year: number | null
  end_year: number | null
  created_at: string
}

export interface Certification {
  id: string
  resume_id: string
  name: string
  issuing_organization: string | null
  year: number | null
  duration_months: number | null
  created_at: string
}

export interface Application {
  id: string
  job_id: string
  resume_id: string
  applicant_id: string
  cover_letter: string | null
  status: ApplicationStatus
  created_at: string
  updated_at: string
}

export interface SavedJob {
  id: string
  user_id: string
  job_id: string
  created_at: string
}

export interface SavedSearch {
  id: string
  user_id: string
  name: string | null
  keyword: string | null
  category_id: string | null
  location_id: string | null
  salary_min: number | null
  salary_max: number | null
  employment_type: EmploymentType | null
  work_format: WorkFormat | null
  created_at: string
}

export interface Article {
  id: string
  title_ro: string
  title_en: string
  slug: string
  content_ro: string
  content_en: string
  excerpt_ro: string | null
  excerpt_en: string | null
  cover_image_url: string | null
  author_id: string | null
  category: string | null
  is_published: boolean
  published_at: string | null
  views_count: number
  created_at: string
  updated_at: string
}
