/*
  # Create customers table

  1. New Tables
    - `customers`
      - `id` (uuid, primary key)
      - `name` (text, not null)
      - `email` (text, not null, unique)
      - `phone` (text, not null)
      - `company` (text, not null)
      - `address` (text, not null)
      - `city` (text, not null)
      - `country` (text, not null)
      - `created_at` (timestamptz, default now())
      - `updated_at` (timestamptz, default now())

  2. Security
    - Enable RLS on `customers` table
    - Add policies for authenticated users to perform CRUD operations
*/

CREATE TABLE IF NOT EXISTS customers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text UNIQUE NOT NULL,
  phone text NOT NULL,
  company text NOT NULL,
  address text NOT NULL,
  city text NOT NULL,
  country text NOT NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE customers ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Enable read access for all users" ON customers
  FOR SELECT TO anon, authenticated
  USING (true);

CREATE POLICY "Enable insert for all users" ON customers
  FOR INSERT TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Enable update for all users" ON customers
  FOR UPDATE TO anon, authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Enable delete for all users" ON customers
  FOR DELETE TO anon, authenticated
  USING (true);

-- Insert sample data
INSERT INTO customers (name, email, phone, company, address, city, country) VALUES
  ('Jan de Vries', 'jan@techbedrijf.nl', '+31 6 12345678', 'Tech Bedrijf B.V.', 'Keizersgracht 123', 'Amsterdam', 'Nederland'),
  ('Sophie Bakker', 'sophie@innovatie.nl', '+31 6 23456789', 'Innovatie Solutions', 'Westerstraat 45', 'Rotterdam', 'Nederland'),
  ('Pieter Jansen', 'pieter@digitaal.nl', '+31 6 34567890', 'Digitaal Marketing', 'Oudegracht 78', 'Utrecht', 'Nederland'),
  ('Emma van Dijk', 'emma@creative.nl', '+31 6 45678901', 'Creative Agency', 'Markt 12', 'Den Haag', 'Nederland'),
  ('Lucas Vermeer', 'lucas@webdesign.nl', '+31 6 56789012', 'WebDesign Pro', 'Stationsplein 34', 'Eindhoven', 'Nederland'),
  ('Anna de Jong', 'anna@consulting.nl', '+31 6 67890123', 'Business Consulting', 'Grote Markt 56', 'Groningen', 'Nederland'),
  ('Thomas Smit', 'thomas@software.nl', '+31 6 78901234', 'Software Solutions', 'Vismarkt 89', 'Maastricht', 'Nederland'),
  ('Lisa Mulder', 'lisa@ecommerce.nl', '+31 6 89012345', 'E-commerce Experts', 'Heuvelstraat 23', 'Tilburg', 'Nederland');