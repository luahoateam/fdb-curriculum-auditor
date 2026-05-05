-- Seed Scholars
INSERT INTO scholars (name, book_title, url) VALUES ('Robert Shiller', 'Finance and the Good Society', 'https://economics.yale.edu/people/robert-j-shiller');
INSERT INTO scholars (name, book_title, url) VALUES ('Richard Thaler', 'Nudge', 'https://www.chicagobooth.edu/faculty/directory/t/richard-h-thaler');
INSERT INTO scholars (name, book_title, url) VALUES ('Daniel Kahneman', 'Thinking, Fast and Slow', 'https://psychology.princeton.edu/people/daniel-kahneman');
INSERT INTO scholars (name, book_title, url) VALUES ('Dan Ariely', 'Predictably Irrational', 'https://danariely.com/');

-- Seed Courses
INSERT OR IGNORE INTO courses (code, name, level) VALUES ('PHI5001', 'Philosophy', 'Master');
INSERT OR IGNORE INTO courses (code, name, level) VALUES ('INS6058', 'Financial Analysis', 'Master');
INSERT OR IGNORE INTO courses (code, name, level) VALUES ('INS6049', 'Economic Analysis', 'Master');
INSERT OR IGNORE INTO courses (code, name, level) VALUES ('INS6065', 'Data Mining & Business Analytics', 'Master');
INSERT OR IGNORE INTO courses (code, name, level) VALUES ('INS7034', 'Research Methodology', 'Master');
INSERT OR IGNORE INTO courses (code, name, level) VALUES ('INS7049', 'Social Media, Marketing and Platforms', 'Master');

-- Seed Concepts (Linking to scholars using subqueries)
INSERT INTO concepts (scholar_id, name, description) VALUES ((SELECT id FROM scholars WHERE name='Robert Shiller'), 'Animal Spirits', 'Human emotions that drive financial decisions.');
INSERT INTO concepts (scholar_id, name, description) VALUES ((SELECT id FROM scholars WHERE name='Robert Shiller'), 'Good Society', 'Role of finance in society.');
INSERT INTO concepts (scholar_id, name, description) VALUES ((SELECT id FROM scholars WHERE name='Richard Thaler'), 'Nudge', 'Subtle context changes that influence behavior.');
INSERT INTO concepts (scholar_id, name, description) VALUES ((SELECT id FROM scholars WHERE name='Daniel Kahneman'), 'Loss Aversion', 'Preferring avoiding losses over acquiring gains.');
INSERT INTO concepts (scholar_id, name, description) VALUES ((SELECT id FROM scholars WHERE name='Robert Shiller'), 'Financial Ethics', 'Moral principles in finance.');

-- Seed Initial Mappings (To demonstrate the Gap)
-- Mapping Behavioral Finance to Social Media (Status: Present, but flawed)
INSERT INTO knowledge_maps (course_id, concept_id, status, evidence_note) 
VALUES ((SELECT id FROM courses WHERE code='INS7049'), (SELECT id FROM concepts WHERE name='Nudge'), 'Present', 'Partially covered in marketing context');

-- Mapping Ethics to Research Methodology (Status: Present, but general)
INSERT INTO knowledge_maps (course_id, concept_id, status, evidence_note) 
VALUES ((SELECT id FROM courses WHERE code='INS7034'), (SELECT id FROM concepts WHERE name='Financial Ethics'), 'Present', 'Covered as research ethics only');
