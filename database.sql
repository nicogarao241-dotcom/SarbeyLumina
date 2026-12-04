DROP TABLE IF EXISTS responses;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS surveys;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('researcher','respondent') NOT NULL
);

CREATE TABLE surveys (
  id INT AUTO_INCREMENT PRIMARY KEY,
  researcher_id INT NOT NULL,
  title VARCHAR(150) NOT NULL,
  description TEXT,
  status ENUM('draft','open','closed') DEFAULT 'draft',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (researcher_id) REFERENCES users(id)
);

CREATE TABLE questions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  survey_id INT NOT NULL,
  question_text VARCHAR(255) NOT NULL,
  question_type ENUM('multiple_choice','rating','text') NOT NULL,
  options TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (survey_id) REFERENCES surveys(id) ON DELETE CASCADE
);

CREATE TABLE responses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  survey_id INT NOT NULL,
  question_id INT NOT NULL,
  respondent_id INT NOT NULL,
  answer TEXT NOT NULL,
  submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY one_answer_per_question (question_id, respondent_id),
  FOREIGN KEY (survey_id) REFERENCES surveys(id) ON DELETE CASCADE,
  FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
  FOREIGN KEY (respondent_id) REFERENCES users(id)
);

INSERT INTO users (id, username, password, role) VALUES
(1, 'researcher1', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'researcher'),
(2, 'researcher2', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'researcher'),
(3, 'respondent1', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'respondent'),
(4, 'respondent2', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'respondent');

INSERT INTO surveys (id, researcher_id, title, description, status) VALUES
(1, 1, 'Study Habits of LCC Students', 'Open survey: should PASS', 'open'),
(2, 1, 'Campus Wi-Fi Feedback', 'Closed survey: answering should FAIL', 'closed'),
(3, 2, 'Canteen Satisfaction', 'Owned by researcher2: researcher1 should NOT access', 'open');


INSERT INTO questions (id, survey_id, question_text, question_type, options) VALUES
(1, 1, 'Where do you usually study?', 'multiple_choice', 'Home,Library,Canteen'),
(2, 1, 'Rate your study habits (1-5)', 'rating', '1,2,3,4,5'),
(3, 1, 'Any advice for other students?', 'text', NULL),
(4, 3, 'Is the canteen food affordable?', 'multiple_choice', 'Yes,No');
