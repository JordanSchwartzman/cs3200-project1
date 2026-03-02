# CS3200 Project 1 — Campus Study Group & Session Management

A relational database system for managing student study groups, sessions, rooms, and attendance. Built for CS3200 (Database Systems) at Northeastern University.

---

## Project Structure

```
Project1/
├── schema.sql          MySQL DDL — all 8 tables with constraints and cascades
├── seed.sql            Sample data — 10 students, 3 groups, 6 sessions, etc.
├── BCNFProof.md        Formal relational schema + BCNF proofs for all relations
├── queries/
│   ├── q1_three_table_join.sql     JOIN across 4 tables (student attendance)
│   ├── q2_subquery.sql             NOT EXISTS correlated subquery
│   ├── q3_groupby_having.sql       GROUP BY session HAVING present count ≥ 3
│   ├── q4_complex_where.sql        Multi-condition AND/OR WHERE clause
│   └── q5_window_function.sql      ROW_NUMBER() PARTITION BY group
└── app/
    ├── server.js       Express entry point (port 3000)
    ├── db.js           Shared SQLite database connection
    ├── package.json
    ├── routes/
    │   ├── studyGroups.js   CRUD for StudyGroup
    │   └── sessions.js      CRUD for Session (with group filter)
    └── views/           EJS templates for all CRUD pages
```

---

## Database Setup (MySQL)

```bash
# Create the schema
mysql -u root -p your_database < schema.sql

# Load seed data
mysql -u root -p your_database < seed.sql
```

To run a query:
```bash
mysql -u root -p your_database < queries/q1_three_table_join.sql
```

---

## Web App Setup (Node + Express)

The app uses SQLite locally for development (same schema, no MySQL server required).

**Step 1 — Build the database** (run once from the project root):
```bash
sqlite3 study_groups.db < schema.sql
sqlite3 study_groups.db < seed.sql
```

**Step 2 — Install dependencies** (run once):
```bash
cd app
npm install
```

**Step 3 — Start the server:**
```bash
node server.js
```

You should see:
```
Connected to SQLite database at .../study_groups.db
Study Group app running at http://localhost:3000
```

**Step 4 — Open in your browser:**

- Study Groups: [http://localhost:3000/groups](http://localhost:3000/groups)
- Sessions: [http://localhost:3000/sessions](http://localhost:3000/sessions)

To stop the server, press `Ctrl + C` in the terminal.

---

## App Features

| Route | Description |
|---|---|
| `GET /groups` | List all study groups |
| `GET /groups/new` | Create a new group |
| `GET /groups/:id/edit` | Edit a group |
| `DELETE /groups/:id` | Delete a group (cascades to sessions + attendance) |
| `GET /sessions` | List all sessions (filterable by group) |
| `GET /sessions/new` | Create a new session (dropdowns for group and room) |
| `GET /sessions/:id/edit` | Edit a session |
| `DELETE /sessions/:id` | Delete a session (cascades to attendance) |

---

## Schema Overview

Eight tables covering students, study groups, rooms, sessions, topics, and the junction tables that connect them.

```
Student ──< Membership >── StudyGroup ──< Session >── Room
                                              │
                                              ├──< Attendance >── Student
                                              └──< SessionTopic >── Topic
```

See `BCNFProof.md` for the full formal relational schema and BCNF verification.

---

## Diagrams

- `UMD Conceptual.png` — Conceptual UML class diagram
- `ERD Logical.png` — Logical Crow's Foot ERD
- `CS3200 Project 1.pdf` — Full requirements document
