const scholars = [
  { name: 'Robert Shiller', book_title: 'Finance and the Good Society', url: 'https://economics.yale.edu/people/robert-j-shiller' },
  { name: 'Richard Thaler', book_title: 'Nudge: Improving Decisions about Health, Wealth, and Happiness', url: 'https://www.chicagobooth.edu/faculty/directory/t/richard-h-thaler' },
  { name: 'Daniel Kahneman', book_title: 'Thinking, Fast and Slow', url: 'https://psychology.princeton.edu/people/daniel-kahneman' },
  { name: 'Dan Ariely', book_title: 'Predictably Irrational', url: 'https://danariely.com/' }
];

const concepts = [
  { scholar_name: 'Robert Shiller', name: 'Animal Spirits', description: 'Human emotions that drive financial decisions and the economy.' },
  { scholar_name: 'Robert Shiller', name: 'Good Society', description: 'The role of finance in creating a fair and functional society.' },
  { scholar_name: 'Richard Thaler', name: 'Choice Architecture', description: 'Designing the environment in which people make decisions.' },
  { scholar_name: 'Richard Thaler', name: 'Nudge', description: 'Subtle changes in context that influence behavior without forbidding options.' },
  { scholar_name: 'Daniel Kahneman', name: 'Loss Aversion', description: 'The tendency to prefer avoiding losses to acquiring equivalent gains.' },
  { scholar_name: 'Daniel Kahneman', name: 'Cognitive Biases', description: 'Systematic patterns of deviation from norm or rationality in judgment.' },
  { scholar_name: 'Robert Shiller', name: 'Financial Ethics', description: 'Moral principles that govern individual and institutional behavior in finance.' }
];

const courses = [
  { code: 'PHI5001', name: 'Philosophy', level: 'Master' },
  { code: 'INS6058', name: 'Financial Analysis', level: 'Master' },
  { code: 'INS6049', name: 'Economic Analysis', level: 'Master' },
  { code: 'INS6065', name: 'Data Mining & Business Analytics', level: 'Master' },
  { code: 'INS7034', name: 'Research Methodology', level: 'Master' },
  { code: 'INS7049', name: 'Social Media, Marketing and Platforms', level: 'Master' }
];

async function seed() {
  console.log("🌱 Seeding FDB Knowledge Database...");
  
  // Note: We'll use wrangler d1 execute commands via shell for simplicity in this turn
  let sql = "";
  
  // Scholars
  scholars.forEach(s => {
    sql += `INSERT INTO scholars (name, book_title, url) VALUES ('${s.name}', '${s.book_title}', '${s.url}');\n`;
  });
  
  // Courses
  courses.forEach(c => {
    sql += `INSERT OR IGNORE INTO courses (code, name, level) VALUES ('${c.code}', '${c.name}', '${c.level}');\n`;
  });
  
  // Concepts (Need scholar_id, we'll do this in a multi-step approach or a nested SQL)
  // For the script, we'll just output the SQL file
  return sql;
}

// In a real TDD flow, I'd write a more robust seeder. 
// For now, I'll write the SQL commands directly to a file to be executed by wrangler.
