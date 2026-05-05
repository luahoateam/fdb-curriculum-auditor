-- Detailed Knowledge Pillars from Yale, MIT, and CFA

-- 1. Yale (Behavioral Finance)
INSERT INTO concepts (scholar_id, name, description) VALUES 
((SELECT id FROM scholars WHERE name='Robert Shiller'), 'Asset Price Bubbles', 'Historical and modern bubbles (tech, crypto) driven by psychology.'),
((SELECT id FROM scholars WHERE name='Daniel Kahneman'), 'Representativeness Bias', 'Mental shortcut that leads to stereotypes and misjudging probability.'),
((SELECT id FROM scholars WHERE name='Richard Thaler'), 'Disposition Effect', 'The tendency to sell winning assets too early and hold losing assets too long.'),
((SELECT id FROM scholars WHERE name='Richard Thaler'), 'Limits to Arbitrage', 'Theoretical and practical barriers that prevent rational traders from correcting mispricings.');

-- 2. MIT (Finance Ethics)
-- Note: We'll add MIT/GS Mehos as a scholar first
INSERT INTO scholars (name, book_title, url) VALUES ('Stephanie Mehos', 'Finance Ethics & Regulation', 'https://mitsloan.mit.edu/faculty/directory/stephanie-mehos');

INSERT INTO concepts (scholar_id, name, description) VALUES 
((SELECT id FROM scholars WHERE name='Stephanie Mehos'), 'Fiduciary Responsibility', 'The legal and ethical obligation to act in the best interest of another party.'),
((SELECT id FROM scholars WHERE name='Stephanie Mehos'), 'Organizational Culture Ethics', 'Impact of firm culture and leadership on individual ethical behavior.'),
((SELECT id FROM scholars WHERE name='Stephanie Mehos'), 'Regulatory Impact Assessment', 'Analyzing how ethical lapses lead to new financial regulations.');

-- 3. CFA (Standards of Professional Conduct)
-- Note: We'll add CFA Institute as an entity in scholars for consistency
INSERT INTO scholars (name, book_title, url) VALUES ('CFA Institute', 'Standards of Practice Handbook', 'https://www.cfainstitute.org/en/ethics-standards/ethics/code-of-ethics-standards-of-conduct-guidance');

INSERT INTO concepts (scholar_id, name, description) VALUES 
((SELECT id FROM scholars WHERE name='CFA Institute'), 'Standard I: Professionalism', 'Knowledge of Law, Independence, Misrepresentation, Misconduct.'),
((SELECT id FROM scholars WHERE name='CFA Institute'), 'Standard II: Market Integrity', 'Material Nonpublic Information, Market Manipulation.'),
((SELECT id FROM scholars WHERE name='CFA Institute'), 'Standard III: Client Duties', 'Loyalty, Prudence, Care, Fair Dealing, Suitability.'),
((SELECT id FROM scholars WHERE name='CFA Institute'), 'Standard VI: Conflicts of Interest', 'Disclosure of Conflicts, Priority of Transactions, Referral Fees.');
