-- work.ro Initial Database Schema
-- Created: 16 May 2026
-- Based on Work.ua structure analysis

-- ==========================================
-- ENUMS
-- ==========================================

CREATE TYPE user_role AS ENUM ('candidate', 'employer');
CREATE TYPE employment_type AS ENUM ('full_time', 'part_time', 'contract', 'internship', 'freelance');
CREATE TYPE experience_level AS ENUM ('no_experience', 'less_than_1_year', '1_to_3_years', '3_to_5_years', '5_plus_years');
CREATE TYPE work_format AS ENUM ('office', 'remote', 'hybrid');
CREATE TYPE language_level AS ENUM ('beginner', 'elementary', 'intermediate', 'upper_intermediate', 'advanced', 'fluent', 'native');
CREATE TYPE application_status AS ENUM ('pending', 'viewed', 'accepted', 'rejected');

-- ==========================================
-- PROFILES (extends Supabase auth.users)
-- ==========================================

CREATE TABLE profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    role user_role NOT NULL DEFAULT 'candidate',
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    phone_verified BOOLEAN DEFAULT FALSE,
    avatar_url TEXT,
    city VARCHAR(100),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- COMPANIES
-- ==========================================

CREATE TABLE companies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    website VARCHAR(255),
    logo_url TEXT,
    industry VARCHAR(100),
    employee_count VARCHAR(50),
    city VARCHAR(100),
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- JOB CATEGORIES
-- ==========================================

CREATE TABLE job_categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name_ro VARCHAR(100) NOT NULL,
    name_en VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    parent_id UUID REFERENCES job_categories(id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- JOB LOCATIONS (Romanian cities)
-- ==========================================

CREATE TABLE job_locations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    county VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- JOBS
-- ==========================================

CREATE TABLE jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
    category_id UUID REFERENCES job_categories(id),
    location_id UUID REFERENCES job_locations(id),
    title VARCHAR(200) NOT NULL,
    slug VARCHAR(200) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    requirements TEXT,
    benefits TEXT,
    salary_min INTEGER,
    salary_max INTEGER,
    salary_currency VARCHAR(3) DEFAULT 'RON',
    salary_period VARCHAR(20) DEFAULT 'monthly',
    employment_type employment_type NOT NULL DEFAULT 'full_time',
    experience_level experience_level NOT NULL DEFAULT 'no_experience',
    work_format work_format NOT NULL DEFAULT 'office',
    is_published BOOLEAN DEFAULT FALSE,
    is_free_listing BOOLEAN DEFAULT TRUE,
    published_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ,
    views_count INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- SKILLS
-- ==========================================

CREATE TABLE skills (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- LANGUAGES
-- ==========================================

CREATE TABLE languages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name_ro VARCHAR(50) NOT NULL,
    name_en VARCHAR(50) NOT NULL,
    code VARCHAR(5) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- EDUCATION LEVELS
-- ==========================================

CREATE TABLE education_levels (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name_ro VARCHAR(50) NOT NULL,
    name_en VARCHAR(50) NOT NULL,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- JOB SKILLS MAP (M:N)
-- ==========================================

CREATE TABLE job_skills_map (
    job_id UUID REFERENCES jobs(id) ON DELETE CASCADE,
    skill_id UUID REFERENCES skills(id) ON DELETE CASCADE,
    PRIMARY KEY (job_id, skill_id)
);

-- ==========================================
-- JOB LANGUAGES MAP (M:N)
-- ==========================================

CREATE TABLE job_languages_map (
    job_id UUID REFERENCES jobs(id) ON DELETE CASCADE,
    language_id UUID REFERENCES languages(id) ON DELETE CASCADE,
    required_level language_level NOT NULL,
    PRIMARY KEY (job_id, language_id)
);

-- ==========================================
-- RESUMES
-- ==========================================

CREATE TABLE resumes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    desired_positions TEXT,
    employment_type employment_type,
    work_format work_format,
    birth_year INTEGER,
    city VARCHAR(100),
    about_me TEXT,
    photo_url TEXT,
    is_published BOOLEAN DEFAULT TRUE,
    is_hidden BOOLEAN DEFAULT FALSE,
    last_updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- RESUME SKILLS MAP (M:N)
-- ==========================================

CREATE TABLE resume_skills_map (
    resume_id UUID REFERENCES resumes(id) ON DELETE CASCADE,
    skill_id UUID REFERENCES skills(id) ON DELETE CASCADE,
    PRIMARY KEY (resume_id, skill_id)
);

-- ==========================================
-- RESUME LANGUAGES MAP (M:N)
-- ==========================================

CREATE TABLE resume_languages_map (
    resume_id UUID REFERENCES resumes(id) ON DELETE CASCADE,
    language_id UUID REFERENCES languages(id) ON DELETE CASCADE,
    proficiency_level language_level NOT NULL,
    PRIMARY KEY (resume_id, language_id)
);

-- ==========================================
-- WORK EXPERIENCES
-- ==========================================

CREATE TABLE work_experiences (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    resume_id UUID REFERENCES resumes(id) ON DELETE CASCADE,
    position VARCHAR(200) NOT NULL,
    company_name VARCHAR(200) NOT NULL,
    company_industry VARCHAR(100),
    city VARCHAR(100),
    start_date DATE NOT NULL,
    end_date DATE,
    is_current BOOLEAN DEFAULT FALSE,
    description TEXT,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- EDUCATIONS
-- ==========================================

CREATE TABLE educations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    resume_id UUID REFERENCES resumes(id) ON DELETE CASCADE,
    institution VARCHAR(200) NOT NULL,
    specialization VARCHAR(200),
    education_level_id UUID REFERENCES education_levels(id),
    city VARCHAR(100),
    start_year INTEGER,
    end_year INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- CERTIFICATIONS
-- ==========================================

CREATE TABLE certifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    resume_id UUID REFERENCES resumes(id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    issuing_organization VARCHAR(200),
    year INTEGER,
    duration_months INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- APPLICATIONS
-- ==========================================

CREATE TABLE applications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    job_id UUID REFERENCES jobs(id) ON DELETE CASCADE,
    resume_id UUID REFERENCES resumes(id) ON DELETE CASCADE,
    applicant_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
    cover_letter TEXT,
    status application_status DEFAULT 'pending',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- SAVED JOBS
-- ==========================================

CREATE TABLE saved_jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
    job_id UUID REFERENCES jobs(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, job_id)
);

-- ==========================================
-- SAVED SEARCHES
-- ==========================================

CREATE TABLE saved_searches (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
    name VARCHAR(200),
    keyword VARCHAR(200),
    category_id UUID REFERENCES job_categories(id),
    location_id UUID REFERENCES job_locations(id),
    salary_min INTEGER,
    salary_max INTEGER,
    employment_type employment_type,
    work_format work_format,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- ARTICLES (Blog)
-- ==========================================

CREATE TABLE articles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title_ro VARCHAR(300) NOT NULL,
    title_en VARCHAR(300) NOT NULL,
    slug VARCHAR(300) UNIQUE NOT NULL,
    content_ro TEXT NOT NULL,
    content_en TEXT NOT NULL,
    excerpt_ro TEXT,
    excerpt_en TEXT,
    cover_image_url TEXT,
    author_id UUID REFERENCES profiles(id),
    category VARCHAR(100),
    is_published BOOLEAN DEFAULT FALSE,
    published_at TIMESTAMPTZ,
    views_count INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- INDEXES
-- ==========================================

CREATE INDEX idx_jobs_company ON jobs(company_id);
CREATE INDEX idx_jobs_category ON jobs(category_id);
CREATE INDEX idx_jobs_location ON jobs(location_id);
CREATE INDEX idx_jobs_published ON jobs(is_published, published_at);
CREATE INDEX idx_jobs_slug ON jobs(slug);
CREATE INDEX idx_resumes_user ON resumes(user_id);
CREATE INDEX idx_resumes_published ON resumes(is_published, is_hidden);
CREATE INDEX idx_applications_job ON applications(job_id);
CREATE INDEX idx_applications_applicant ON applications(applicant_id);
CREATE INDEX idx_saved_jobs_user ON saved_jobs(user_id);
CREATE INDEX idx_companies_owner ON companies(owner_id);

-- ==========================================
-- ROW LEVEL SECURITY (RLS)
-- ==========================================

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE companies ENABLE ROW LEVEL SECURITY;
ALTER TABLE jobs ENABLE ROW LEVEL SECURITY;
ALTER TABLE resumes ENABLE ROW LEVEL SECURITY;
ALTER TABLE applications ENABLE ROW LEVEL SECURITY;
ALTER TABLE saved_jobs ENABLE ROW LEVEL SECURITY;
ALTER TABLE saved_searches ENABLE ROW LEVEL SECURITY;
ALTER TABLE articles ENABLE ROW LEVEL SECURITY;

-- Profiles: users can read all, update only their own
CREATE POLICY "Profiles are viewable by everyone" ON profiles
    FOR SELECT USING (true);
CREATE POLICY "Users can update own profile" ON profiles
    FOR UPDATE USING (auth.uid() = id);

-- Companies: viewable by all, editable by owner
CREATE POLICY "Companies are viewable by everyone" ON companies
    FOR SELECT USING (true);
CREATE POLICY "Users can manage own companies" ON companies
    FOR ALL USING (auth.uid() = owner_id);

-- Jobs: published jobs viewable by all, drafts only by owner
CREATE POLICY "Published jobs are viewable by everyone" ON jobs
    FOR SELECT USING (is_published = true OR company_id IN (
        SELECT id FROM companies WHERE owner_id = auth.uid()
    ));
CREATE POLICY "Employers can manage own jobs" ON jobs
    FOR ALL USING (company_id IN (
        SELECT id FROM companies WHERE owner_id = auth.uid()
    ));

-- Resumes: published resumes viewable by all, hidden only by owner
CREATE POLICY "Published resumes are viewable by everyone" ON resumes
    FOR SELECT USING (is_published = true AND is_hidden = false OR user_id = auth.uid());
CREATE POLICY "Users can manage own resumes" ON resumes
    FOR ALL USING (user_id = auth.uid());

-- Applications: only applicant and job owner can see
CREATE POLICY "Users can view own applications" ON applications
    FOR SELECT USING (applicant_id = auth.uid() OR job_id IN (
        SELECT j.id FROM jobs j JOIN companies c ON j.company_id = c.id WHERE c.owner_id = auth.uid()
    ));
CREATE POLICY "Users can create own applications" ON applications
    FOR INSERT WITH CHECK (applicant_id = auth.uid());

-- Saved jobs: only owner can see
CREATE POLICY "Users can manage own saved jobs" ON saved_jobs
    FOR ALL USING (user_id = auth.uid());

-- Saved searches: only owner can see
CREATE POLICY "Users can manage own saved searches" ON saved_searches
    FOR ALL USING (user_id = auth.uid());

-- Articles: published articles viewable by all
CREATE POLICY "Published articles are viewable by everyone" ON articles
    FOR SELECT USING (is_published = true);

-- ==========================================
-- SEED DATA: Romanian Cities
-- ==========================================

INSERT INTO job_locations (name, county, is_remote) VALUES
    ('București', 'București', false),
    ('Cluj-Napoca', 'Cluj', false),
    ('Timișoara', 'Timiș', false),
    ('Iași', 'Iași', false),
    ('Constanța', 'Constanța', false),
    ('Craiova', 'Dolj', false),
    ('Brașov', 'Brașov', false),
    ('Galați', 'Galați', false),
    ('Oradea', 'Bihor', false),
    ('Sibiu', 'Sibiu', false),
    ('Arad', 'Arad', false),
    ('Ploiești', 'Prahova', false),
    ('Brăila', 'Brăila', false),
    ('Buzău', 'Buzău', false),
    ('Pitești', 'Argeș', false),
    ('Satu Mare', 'Satu Mare', false),
    ('Baia Mare', 'Maramureș', false),
    ('Bacău', 'Bacău', false),
    ('Suceava', 'Suceava', false),
    ('Botoșani', 'Botoșani', false),
    ('Remote', null, true);

-- ==========================================
-- SEED DATA: Job Categories
-- ==========================================

INSERT INTO job_categories (name_ro, name_en, slug) VALUES
    ('IT și Tehnologie', 'IT and Technology', 'it-technology'),
    ('Vânzări', 'Sales', 'sales'),
    ('Marketing și PR', 'Marketing and PR', 'marketing-pr'),
    ('Finanțe și Contabilitate', 'Finance and Accounting', 'finance-accounting'),
    ('Resurse Umane', 'Human Resources', 'human-resources'),
    ('Servicii Clienți', 'Customer Service', 'customer-service'),
    ('Logistică și Transport', 'Logistics and Transport', 'logistics-transport'),
    ('Construcții', 'Construction', 'construction'),
    ('Sănătate și Farmacie', 'Health and Pharmacy', 'health-pharmacy'),
    ('Educație și Training', 'Education and Training', 'education-training'),
    ('HoReCa', 'HoReCa', 'horeca'),
    ('Producție și Manufacturing', 'Production and Manufacturing', 'production-manufacturing'),
    ('Juridic', 'Legal', 'legal'),
    ('Administrație și Birou', 'Administration and Office', 'administration-office'),
    ('Design și Creativ', 'Design and Creative', 'design-creative');

-- ==========================================
-- SEED DATA: Languages
-- ==========================================

INSERT INTO languages (name_ro, name_en, code) VALUES
    ('Română', 'Romanian', 'ro'),
    ('Engleză', 'English', 'en'),
    ('Franceză', 'French', 'fr'),
    ('Germană', 'German', 'de'),
    ('Italiană', 'Italian', 'it'),
    ('Spaniolă', 'Spanish', 'es'),
    ('Maghiară', 'Hungarian', 'hu'),
    ('Rusă', 'Russian', 'ru'),
    ('Ucraineană', 'Ukrainian', 'uk');

-- ==========================================
-- SEED DATA: Education Levels
-- ==========================================

INSERT INTO education_levels (name_ro, name_en, sort_order) VALUES
    ('Studii medii', 'High School', 1),
    ('Studii postliceale', 'Post-secondary', 2),
    ('Licență', 'Bachelor', 3),
    ('Master', 'Master', 4),
    ('Doctorat', 'PhD', 5);

-- ==========================================
-- FUNCTION: Auto-update updated_at
-- ==========================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON profiles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_companies_updated_at BEFORE UPDATE ON companies
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_jobs_updated_at BEFORE UPDATE ON jobs
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_resumes_updated_at BEFORE UPDATE ON resumes
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_applications_updated_at BEFORE UPDATE ON applications
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_articles_updated_at BEFORE UPDATE ON articles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
