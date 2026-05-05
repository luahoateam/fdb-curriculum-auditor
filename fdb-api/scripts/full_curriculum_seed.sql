-- Comprehensive Seed for Bachelor and Master FDB Courses

-- Clean existing to avoid duplicates if needed (Courses only)
-- DELETE FROM courses;

-- BACHELOR COURSES
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('PHI1006', 'Marxist-Leninist Philosophy', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('PEC1008', 'Marx-Lenin Political Economy', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('PHI1002', 'Scientific Socialism', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('HIS1001', 'History of Vietnam Communist Party', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('POL1001', 'Ho Chi Minh''s Ideology', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV1019', 'Introduction to Digital Technology and AI', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('THL1057', 'State and General Law', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV1015', 'Introduction to FinTech and Digital Business', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2008', 'Programming Techniques', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2011', 'Personal Development and Career Management', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV1014', 'Introduction to Economics', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2012', 'Business Organization and Management', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2013', 'Econometrics', 4, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2014', 'Fundamentals of Finance', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2015', 'Principles of Accounting', 4, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2016', 'Databases', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2017', 'Web Design and Development', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2010', 'Leadership and Team Building', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV3009', 'Entrepreneurship', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ISV2044', 'Technology and Society', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3274', 'Programming Language for Data Science', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3080', 'Artificial Intelligence', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3254', 'Introduction to Data Science', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3056', 'Information System Modeling and Design', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3028', 'Risk Management and Insurance', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INE3060', 'E-Commerce', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS2060', 'IT and Business Innovation', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS2023', 'Operations Management', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3061', 'Enterprise Information Systems', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3050', 'Data Structures and Algorithms', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3021', 'Global Supply Chain Management', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS2058', 'Intellectual Property Rights', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3209', 'Customer Relationship Management', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3173', 'Marketing and Media', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3139', 'Digital Skills and Innovation', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3273', 'Corporate Finance', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3068', 'E-Payment Processes & Technology', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('FIB3005', 'Investment and Portfolio Management', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS1076', 'Methodology of Natural Science and Technology', 2, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3062', 'Principles of Information Security', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3212', 'Blockchain and Cryptocurrency', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3032', 'International Finance', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3046', 'Machine Learning', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3259', 'Financial Data Analysis', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3233', 'Information Systems for Banks', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS2003', 'Principles of Marketing', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3235', 'Digital Marketing', 4, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3283', 'Marketing Decision Analysis', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS3067', 'Retail Banking Processes & Technology', 3, 'Bachelor');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS2037', 'Business Information Systems and Processes', 3, 'Bachelor');

-- MASTER COURSES
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('PHI5001', 'Philosophy', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('ENG5001', 'English B2 (postgraduate)', 5, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS6058', 'Financial Analysis', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS6049', 'Economic Analysis', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS6065', 'Data Mining & Business Analytics', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS6027', 'Modern Machine Learning and Applications', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7104', 'Seminar', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7041', 'Statistical Model for Data Analytics in Finance', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7030', 'Advanced Information Security', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7027', 'Blockchain and Application', 2, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7034', 'Research Methodology', 2, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7042', 'Text Analytics and NLP in Finance', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7044', 'Contemporary Issues in Fintech', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7040', 'Optimization in Finance', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7025', 'Big Data Analytics', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7105', 'Quantitative Methods for Management', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7045', 'E-Business', 3, 'Master');
INSERT OR IGNORE INTO courses (code, name, credits, level) VALUES ('INS7049', 'Social Media, Marketing and Platforms', 3, 'Master');
