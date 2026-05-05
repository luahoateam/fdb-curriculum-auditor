-- Seed Data for Benchmarking and Case Studies

-- 1. YALE
INSERT INTO benchmark_courses (institution, course_code, course_name, description, is_mandatory) VALUES 
('Yale University', 'MGT 641', 'Behavioral Finance', 'Limits to arbitrage, cognitive biases (overconfidence, anchoring), prospect theory, and market bubbles.', 1),
('Yale University', 'MGT 532', 'Business Ethics', 'Fiduciary responsibility, ethical dilemmas in investment, and institutional stewardship.', 1);

-- 2. MIT
INSERT INTO benchmark_courses (institution, course_code, course_name, description, is_mandatory) VALUES 
('MIT', '15.S06', 'Finance Ethics & Regulation', 'Ethical challenges in financial practice and the evolution of post-2008 regulation.', 1),
('MIT', '15.433', 'Consumer Finance and Fintech', 'Rational vs. behavioral models of consumer decision-making and role of AI in debt.', 0);

-- 3. NUS
INSERT INTO benchmark_courses (institution, course_code, course_name, description, is_mandatory) VALUES 
('NUS', 'FT5012', 'Risk, Security and Compliance', 'Regulatory compliance (RegTech), data privacy, and building Digital Trust.', 1);

-- 4. RMIT
INSERT INTO benchmark_courses (institution, course_code, course_name, description, is_mandatory) VALUES 
('RMIT', 'ECON1558', 'The Blockchain Economy', 'Political and ethical challenges of DLT and institutional cryptoeconomics.', 1),
('RMIT', 'BAFI3284', 'Frontiers in Fintech', 'Includes specialized modules on Behavioral Finance and sustainable investing.', 1);

-- 5. CFA STANDARDS
INSERT INTO benchmark_courses (institution, course_code, course_name, description, is_mandatory) VALUES 
('CFA Institute', 'Standard I', 'Professionalism', 'Knowledge of the law, independence, objectivity, and prevention of misrepresentation.', 1),
('CFA Institute', 'Standard II', 'Integrity of Capital Markets', 'Material nonpublic information and market manipulation.', 1),
('CFA Institute', 'Standard III', 'Duties to Clients', 'Loyalty, prudence, care, and fair dealing.', 1);

-- 6. CASE STUDIES (Extracts from CFA Ethics in Practice)
INSERT INTO case_studies (title, category, summary, lesson_learned, source_reference) VALUES 
('The Overconfident Analyst', 'Professionalism', 'An analyst ignored market signals due to overconfidence in their own model, leading to client losses.', 'Overconfidence bias can lead to failure in fiduciary duty.', 'CFA Ethics in Practice Casebook'),
('Front-Running Clients', 'Conflicts of Interest', 'A trader executed personal trades before a large client order to profit from the price movement.', 'Client interests must always come before personal gain.', 'CFA Ethics in Practice Casebook'),
('Misleading Performance', 'Professionalism', 'A fintech platform selectively showed winning portfolios while hiding losing ones in advertisements.', 'Integrity in performance reporting is essential for digital trust.', 'CFA Ethics in Practice Casebook');
