/*
  # Create companies table

  1. New Tables
    - `companies` (bedrijven)
      - `id` (uuid, primary key)
      - `name` (text, not null)
      - `industry` (text, not null)
      - `email` (text, not null, unique)
      - `phone` (text, not null)
      - `website` (text)
      - `address` (text, not null)
      - `city` (text, not null)
      - `country` (text, not null)
      - `employee_count` (integer)
      - `founded_year` (integer)
      - `created_at` (timestamptz, default now())
      - `updated_at` (timestamptz, default now())

  2. Security
    - Enable RLS on `companies` table
    - Add policies for all users to perform CRUD operations
*/

CREATE TABLE IF NOT EXISTS companies (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  industry text NOT NULL,
  email text UNIQUE NOT NULL,
  phone text NOT NULL,
  website text,
  address text NOT NULL,
  city text NOT NULL,
  country text NOT NULL DEFAULT 'Nederland',
  employee_count integer,
  founded_year integer,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE companies ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Enable read access for all users" ON companies
  FOR SELECT TO anon, authenticated
  USING (true);

CREATE POLICY "Enable insert for all users" ON companies
  FOR INSERT TO anon, authenticated
  WITH CHECK (true);

CREATE POLICY "Enable update for all users" ON companies
  FOR UPDATE TO anon, authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Enable delete for all users" ON companies
  FOR DELETE TO anon, authenticated
  USING (true);

-- Insert 25 sample companies
INSERT INTO companies (name, industry, email, phone, website, address, city, employee_count, founded_year) VALUES
  ('TechVision B.V.', 'Technologie', 'info@techvision.nl', '+31 20 1234567', 'www.techvision.nl', 'Herengracht 450', 'Amsterdam', 85, 2015),
  ('GreenEnergy Solutions', 'Duurzame Energie', 'contact@greenenergy.nl', '+31 10 2345678', 'www.greenenergy.nl', 'Coolsingel 123', 'Rotterdam', 120, 2012),
  ('DataDrive Analytics', 'Data & Analytics', 'hello@datadrive.nl', '+31 30 3456789', 'www.datadrive.nl', 'Vredenburg 45', 'Utrecht', 65, 2018),
  ('CloudFirst Nederland', 'Cloud Computing', 'info@cloudfirst.nl', '+31 70 4567890', 'www.cloudfirst.nl', 'Lange Voorhout 78', 'Den Haag', 95, 2016),
  ('InnovateLab', 'Innovatie & R&D', 'contact@innovatelab.nl', '+31 40 5678901', 'www.innovatelab.nl', 'High Tech Campus 5', 'Eindhoven', 150, 2010),
  ('FinTech Partners', 'Financiële Diensten', 'info@fintechpartners.nl', '+31 50 6789012', 'www.fintechpartners.nl', 'Grote Markt 34', 'Groningen', 75, 2017),
  ('MediaMakers Studio', 'Media & Entertainment', 'hello@mediamakers.nl', '+31 43 7890123', 'www.mediamakers.nl', 'Vrijthof 12', 'Maastricht', 45, 2019),
  ('LogisticsPro', 'Logistiek', 'contact@logisticspro.nl', '+31 13 8901234', 'www.logisticspro.nl', 'Spoorlaan 89', 'Tilburg', 200, 2008),
  ('HealthTech Innovations', 'Gezondheidszorg', 'info@healthtech.nl', '+31 76 9012345', 'www.healthtech.nl', 'Ginnekenweg 56', 'Breda', 110, 2014),
  ('EduSmart Platform', 'Onderwijs & Training', 'hello@edusmart.nl', '+31 24 1234568', 'www.edusmart.nl', 'Mariënburg 23', 'Nijmegen', 55, 2020),
  ('RetailRevolution', 'Retail & E-commerce', 'contact@retailrev.nl', '+31 26 2345679', 'www.retailrev.nl', 'Velperplein 45', 'Arnhem', 130, 2013),
  ('AgriTech Solutions', 'Agrarische Technologie', 'info@agritech.nl', '+31 58 3456780', 'www.agritech.nl', 'Wirdumerdijk 67', 'Leeuwarden', 80, 2016),
  ('SmartCity Developers', 'Vastgoed & Ontwikkeling', 'hello@smartcity.nl', '+31 38 4567891', 'www.smartcity.nl', 'Grote Kerkplein 12', 'Zwolle', 90, 2011),
  ('CyberSecure Nederland', 'Cybersecurity', 'contact@cybersecure.nl', '+31 72 5678902', 'www.cybersecure.nl', 'Gedempte Oudegracht 34', 'Alkmaar', 70, 2018),
  ('AutoTech Innovations', 'Automotive', 'info@autotech.nl', '+31 23 6789013', 'www.autotech.nl', 'Grote Houtstraat 56', 'Haarlem', 105, 2015),
  ('FoodTech Partners', 'Voedsel & Dranken', 'hello@foodtech.nl', '+31 71 7890124', 'www.foodtech.nl', 'Breestraat 78', 'Leiden', 60, 2019),
  ('TravelTech Solutions', 'Reizen & Toerisme', 'contact@traveltech.nl', '+31 15 8901235', 'www.traveltech.nl', 'Markt 90', 'Delft', 85, 2017),
  ('SportsTech Group', 'Sport & Recreatie', 'info@sportstech.nl', '+31 35 9012346', 'www.sportstech.nl', 'Arnhemseweg 23', 'Hilversum', 95, 2016),
  ('FashionForward B.V.', 'Mode & Textiel', 'hello@fashionforward.nl', '+31 74 1234569', 'www.fashionforward.nl', 'Walstraat 45', 'Enschede', 75, 2014),
  ('BuildSmart Construction', 'Bouw & Constructie', 'contact@buildsmart.nl', '+31 53 2345670', 'www.buildsmart.nl', 'Oude Markt 67', 'Enschede', 140, 2009),
  ('LegalTech Advisors', 'Juridische Diensten', 'info@legaltech.nl', '+31 33 3456781', 'www.legaltech.nl', 'Arnhemsestraat 12', 'Amersfoort', 50, 2020),
  ('EventPro Management', 'Evenementen', 'hello@eventpro.nl', '+31 45 4567892', 'www.eventpro.nl', 'Stationsstraat 34', 'Heerlen', 65, 2018),
  ('CleanTech Services', 'Schoonmaak & Facility', 'contact@cleantech.nl', '+31 46 5678903', 'www.cleantech.nl', 'Markt 56', 'Sittard', 180, 2010),
  ('DesignStudio Creative', 'Design & Creatie', 'info@designstudio.nl', '+31 77 6789014', 'www.designstudio.nl', 'Markt 78', 'Venlo', 40, 2021),
  ('ConsultPro Partners', 'Consultancy', 'hello@consultpro.nl', '+31 495 7890125', 'www.consultpro.nl', 'Markt 90', 'Weert', 55, 2019);