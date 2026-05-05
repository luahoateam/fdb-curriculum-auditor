-- Deep Mapping: Linking International Concepts to FDB Courses based on analysis
-- Note: Fixed concept names to match database

-- 1. Behavioral Finance (Yale/Thaler) -> Partially in Social Media, Marketing and Platforms
INSERT OR REPLACE INTO knowledge_maps (course_id, concept_id, status, evidence_note) VALUES 
((SELECT id FROM courses WHERE code='INS7049'), (SELECT id FROM concepts WHERE name='Nudge'), 'Present', 'Currently partially covered under Consumer Behavior in Marketing context.'),
((SELECT id FROM courses WHERE code='INS7049'), (SELECT id FROM concepts WHERE name='Loss Aversion'), 'Present', 'Covered as a psychological factor in marketing decisions.'),
((SELECT id FROM courses WHERE code='INS7049'), (SELECT id FROM concepts WHERE name='Representativeness Bias'), 'Present', 'Briefly mentioned in Social Media impact analysis.');

-- 2. Ethics (MIT/CFA) -> Partially in Research Methodology and Philosophy
INSERT OR REPLACE INTO knowledge_maps (course_id, concept_id, status, evidence_note) VALUES 
((SELECT id FROM courses WHERE code='INS7034'), (SELECT id FROM concepts WHERE name='Financial Ethics'), 'Gap', 'Research ethics are covered, but specific Financial Professional Ethics are missing.'),
((SELECT id FROM courses WHERE code='PHI5001'), (SELECT id FROM concepts WHERE name='Good Society'), 'Gap', 'General philosophy is covered, but Shiller’s "Finance and the Good Society" perspective is missing.');

-- 3. Technical Behavioral Elements -> Financial Data Analysis
INSERT OR REPLACE INTO knowledge_maps (course_id, concept_id, status, evidence_note) VALUES 
((SELECT id FROM courses WHERE code='INS3259'), (SELECT id FROM concepts WHERE name='Asset Price Bubbles'), 'Gap', 'Opportunity to integrate into data model validation modules.');

-- 4. CFA Standards -> General Law
INSERT OR REPLACE INTO knowledge_maps (course_id, concept_id, status, evidence_note) VALUES 
((SELECT id FROM courses WHERE code='THL1057'), (SELECT id FROM concepts WHERE name='Standard I: Professionalism'), 'Present', 'Basic legal framework is present, but lacks CFA specific professional standards.');
