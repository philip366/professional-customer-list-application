/*
  # Create courses table

  1. New Tables
    - `courses` (cursussen)
      - `id` (uuid, primary key)
      - `title` (text, not null)
      - `description` (text, not null)
      - `category` (text, not null)
      - `level` (text, not null)
      - `duration_hours` (integer, not null)
      - `price` (decimal, not null)
      - `max_participants` (integer)
      - `instructor` (text, not null)
      - `start_date` (date)
      - `end_date` (date)
      - `location` (text)
      - `is_online` (boolean, default false)
      - `created_at` (timestamptz, default now())
      - `updated_at` (timestamptz, default now())

  2. Security
    - Enable RLS on `courses` table
    - Add policies for all users to perform CRUD operations
*/

CREATE TABLE IF NOT EXISTS courses (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  description text NOT NULL,
  category text NOT NULL,
  level text NOT NULL,
  duration_hours integer NOT NULL,
  price decimal(10,2) NOT NULL,
  max_participants integer,
  instructor text NOT NULL,
  start_date date,
  end_date date,
  location text,
  is_online boolean DEFAULT false,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE courses ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Enable read access for all users" ON courses
  FOR SELECT TO anon, authenticated
  USING (true);

CREATE POLICY "Enable insert for all users" ON courses
  FOR INSERT TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Enable update for all users" ON courses
  FOR UPDATE TO anon, authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Enable delete for all users" ON courses
  FOR DELETE TO anon, authenticated
  USING (true);

-- Insert 25 sample courses
INSERT INTO courses (title, description, category, level, duration_hours, price, max_participants, instructor, start_date, end_date, location, is_online) VALUES
  ('Python Programmeren voor Beginners', 'Leer de basis van Python programmeren in deze interactieve cursus', 'Programmeren', 'Beginner', 40, 899.00, 20, 'Dr. Jan Bakker', '2025-02-15', '2025-03-15', 'Amsterdam', false),
  ('Advanced JavaScript & React', 'Diepgaande cursus over moderne JavaScript en React development', 'Programmeren', 'Gevorderd', 60, 1299.00, 15, 'Sophie van Dam', '2025-02-20', '2025-04-10', 'Online', true),
  ('Data Science met Python', 'Ontdek data analyse en machine learning met Python', 'Data Science', 'Gemiddeld', 80, 1599.00, 18, 'Prof. Pieter de Vries', '2025-03-01', '2025-05-01', 'Utrecht', false),
  ('Cybersecurity Fundamentals', 'Leer de basis van cybersecurity en ethical hacking', 'Security', 'Beginner', 50, 1099.00, 25, 'Emma Jansen', '2025-02-10', '2025-03-20', 'Online', true),
  ('Cloud Computing met AWS', 'Masterclass over Amazon Web Services en cloud architectuur', 'Cloud', 'Gevorderd', 70, 1499.00, 12, 'Lucas Vermeer', '2025-03-15', '2025-05-15', 'Rotterdam', false),
  ('Digital Marketing Strategie', 'Ontwikkel effectieve online marketing campagnes', 'Marketing', 'Gemiddeld', 35, 799.00, 30, 'Anna de Jong', '2025-02-25', '2025-03-25', 'Online', true),
  ('UI/UX Design Masterclass', 'Leer professioneel gebruikersinterfaces ontwerpen', 'Design', 'Gemiddeld', 45, 999.00, 20, 'Thomas Smit', '2025-03-05', '2025-04-15', 'Amsterdam', false),
  ('Agile & Scrum Certificering', 'Officiële Scrum Master certificeringscursus', 'Projectmanagement', 'Beginner', 24, 699.00, 25, 'Lisa Mulder', '2025-02-18', '2025-02-28', 'Den Haag', false),
  ('Machine Learning Fundamentals', 'Introductie tot machine learning en AI', 'AI & ML', 'Gemiddeld', 90, 1799.00, 15, 'Dr. Mark Visser', '2025-03-10', '2025-06-10', 'Online', true),
  ('SQL Database Management', 'Leer databases ontwerpen en beheren met SQL', 'Database', 'Beginner', 40, 849.00, 22, 'Sarah Koning', '2025-02-22', '2025-03-22', 'Utrecht', false),
  ('DevOps Engineering', 'Complete cursus over DevOps praktijken en tools', 'DevOps', 'Gevorderd', 65, 1399.00, 16, 'Kevin Brouwer', '2025-03-20', '2025-05-20', 'Online', true),
  ('Blockchain & Cryptocurrency', 'Ontdek blockchain technologie en crypto', 'Blockchain', 'Gemiddeld', 55, 1199.00, 18, 'Nina van Dijk', '2025-02-28', '2025-04-15', 'Amsterdam', false),
  ('Excel voor Professionals', 'Geavanceerde Excel technieken en data analyse', 'Productiviteit', 'Gevorderd', 30, 599.00, 35, 'Peter Hendriks', '2025-02-12', '2025-03-05', 'Online', true),
  ('Content Marketing & SEO', 'Leer content creëren en optimaliseren voor zoekmachines', 'Marketing', 'Beginner', 38, 749.00, 28, 'Julia Meijer', '2025-03-08', '2025-04-08', 'Rotterdam', false),
  ('Mobile App Development', 'Bouw native apps voor iOS en Android', 'Programmeren', 'Gevorderd', 85, 1699.00, 12, 'David Scholten', '2025-03-25', '2025-06-25', 'Online', true),
  ('Leadership & Management', 'Ontwikkel je leiderschapsvaardigheden', 'Management', 'Gemiddeld', 42, 899.00, 20, 'Marieke Dekker', '2025-02-15', '2025-03-28', 'Den Haag', false),
  ('Fotografie & Beeldbewerking', 'Professionele fotografie en Adobe Photoshop', 'Creatief', 'Beginner', 48, 849.00, 15, 'Robert van Leeuwen', '2025-03-12', '2025-04-25', 'Amsterdam', false),
  ('Business Intelligence & Analytics', 'Data-gedreven beslissingen nemen met BI tools', 'Data Science', 'Gemiddeld', 60, 1299.00, 18, 'Esther Willems', '2025-02-20', '2025-04-20', 'Online', true),
  ('Ethical Hacking & Penetration Testing', 'Leer systemen testen op kwetsbaarheden', 'Security', 'Gevorderd', 75, 1599.00, 10, 'Frank Jansen', '2025-03-18', '2025-05-30', 'Utrecht', false),
  ('Social Media Marketing', 'Effectieve social media strategieën ontwikkelen', 'Marketing', 'Beginner', 32, 649.00, 30, 'Laura Bakker', '2025-02-16', '2025-03-16', 'Online', true),
  ('Kubernetes & Container Orchestration', 'Masterclass over Kubernetes en Docker', 'DevOps', 'Gevorderd', 55, 1349.00, 14, 'Mike de Groot', '2025-03-22', '2025-05-10', 'Rotterdam', false),
  ('Financial Management', 'Financieel management voor niet-financials', 'Finance', 'Beginner', 36, 799.00, 25, 'Sandra Peters', '2025-02-24', '2025-03-24', 'Amsterdam', false),
  ('Video Production & Editing', 'Professionele video productie en montage', 'Creatief', 'Gemiddeld', 50, 999.00, 16, 'Tim van der Berg', '2025-03-14', '2025-04-28', 'Online', true),
  ('IoT & Smart Devices', 'Internet of Things en slimme apparaten ontwikkelen', 'IoT', 'Gemiddeld', 58, 1199.00, 15, 'Iris Vermeulen', '2025-03-06', '2025-04-30', 'Eindhoven', false),
  ('Public Speaking & Presenteren', 'Leer overtuigend presenteren en spreken in het openbaar', 'Soft Skills', 'Beginner', 28, 549.00, 20, 'Chris Mulder', '2025-02-14', '2025-03-07', 'Den Haag', false);