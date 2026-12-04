## My system: SarbeyLumina: Survey Builder

Developer: Nicomedes Garao (BSIT-3B)

### The problem in my own words

LCC students who are doing research have difficulty creating surveys and collecting answers. They usually use different tools to make questionnaires and manually count the answers using spreadsheets, which takes time and can cause mistakes. My system, SarbeyLumina, will make it easier to create surveys, collect responses, and automatically calculate the results.

### Roles

| Role       | What they can do|
| --- | ---------------------------------------------------------------- |
| Researcher | Can create, view, edit, and delete their own surveys and questions. They can also view the survey results and responses. |
| Respondent | Can view open surveys, answer questions, and submit their responses. They cannot see other people's answers.             |

### Resources (my database tables)

| Resource  | Fields                                                           |
| --------- | ---------------------------------------------------------------- |
| Users     | id, username, password, role                                   |  
|  Surveys  | id, researcher_id, title, description, status, created_at        |
| Questions | id, survey_id, question_text, question_type, options, created_at |
| Responses | id, survey_id, question_id, respondent_id, answer, submitted_at  |

### Key feature

My system will automatically count the answers, calculate the percentages for each option, and get the average for rating questions. It will also prevent one respondent from answering the same survey more than once. These rules must be checked in PHP to make sure users cannot bypass them by changing the frontend.

### Rules (who can do what)

- Researchers can only manage and view their own surveys, questions, responses, and results.
- Respondents can only answer surveys that are open and cannot see other respondents' answers.
- Each respondent can submit only one response per survey.
- Only researchers can create, edit, and delete surveys and questions.
- Users must log in before accessing pages and features based on their roles.
- All passwords must be stored using password hashing for security.
- The system must use prepared statements to protect the database from SQL injection.
- The system must have search and filter features to make finding surveys easier.
- The system must show pagination when the records are more than 20.