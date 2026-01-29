/*
  # Create enrollments junction table

  1. New Tables
    - `enrollments` (inschrijvingen)
      - `id` (uuid, primary key)
      - `company_id` (uuid, foreign key to companies)
      - `course_id` (uuid, foreign key to courses)
      - `enrollment_date` (timestamptz, default now())
      - `status` (text, not null)
      - `participants_count` (integer, not null)
      - `total_price` (decimal)
      - `payment_status` (text, not null)
      - `notes` (text)
      - `created_at` (timestamptz, default now())
      - `updated_at` (timestamptz, default now())

  2. Security
    - Enable RLS on `enrollments` table
    - Add policies for all users to perform CRUD operations

  3. Relationships
    - Many-to-many relationship between companies and courses
*/

CREATE TABLE IF NOT EXISTS enrollments (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id uuid NOT NULL REFERENCES companies(id) ON DELETE CASCADE,
  course_id uuid NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
  enrollment_date timestamptz DEFAULT now(),
  status text NOT NULL DEFAULT 'Actief',
  participants_count integer NOT NULL DEFAULT 1,
  total_price decimal(10,2),
  payment_status text NOT NULL DEFAULT 'In afwachting',
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  UNIQUE(company_id, course_id)
);

ALTER TABLE enrollments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Enable read access for all users" ON enrollments
  FOR SELECT TO anon, authenticated
  USING (true);

CREATE POLICY "Enable insert for all users" ON enrollments
  FOR INSERT TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Enable update for all users" ON enrollments
  FOR UPDATE TO anon, authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Enable delete for all users" ON enrollments
  FOR DELETE TO anon, authenticated
  USING (true);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_enrollments_company_id ON enrollments(company_id);
CREATE INDEX IF NOT EXISTS idx_enrollments_course_id ON enrollments(course_id);
CREATE INDEX IF NOT EXISTS idx_enrollments_status ON enrollments(status);

-- Insert 25 sample enrollments (random combinations of companies and courses)
INSERT INTO enrollments (company_id, course_id, status, participants_count, total_price, payment_status, notes)
SELECT 
  c.id,
  co.id,
  CASE (random() * 3)::int
    WHEN 0 THEN 'Actief'
    WHEN 1 THEN 'Afgerond'
    WHEN 2 THEN 'Gepland'
    ELSE 'Geannuleerd'
  END,
  (random() * 5 + 1)::int,
  co.price * (random() * 5 + 1)::int,
  CASE (random() * 2)::int
    WHEN 0 THEN 'Betaald'
    WHEN 1 THEN 'In afwachting'
    ELSE 'Achterstallig'
  END,
  CASE (random() * 3)::int
    WHEN 0 THEN 'Prioriteit voor management team'
    WHEN 1 THEN 'Groepskorting toegepast'
    WHEN 2 THEN 'Vervolg training gepland'
    ELSE NULL
  END
FROM (
  SELECT id, ROW_NUMBER() OVER (ORDER BY random()) as rn
  FROM companies
  LIMIT 25
) c
CROSS JOIN LATERAL (
  SELECT id, price
  FROM courses
  ORDER BY random()
  LIMIT 1
) co;