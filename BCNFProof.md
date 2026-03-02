# Relational Schema & BCNF Proof
## CS3200 Project 1 — Campus Study Group & Session Management

---

## 1. Formal Relational Schema

```
Student(studentId, name, email, gradYear)
  PK:     {studentId}
  UNIQUE: {email}

StudyGroup(groupId, groupName, description, courseCode)
  PK:     {groupId}

Room(roomId, buildingName, roomNumber)
  PK:     {roomId}
  UNIQUE: {buildingName, roomNumber}

Topic(topicId, topicName)
  PK:     {topicId}
  UNIQUE: {topicName}

Session(sessionId, groupId, roomId, title, startTime, endTime)
  PK:     {sessionId}
  FK:     groupId  → StudyGroup.groupId
  FK:     roomId   → Room.roomId

Membership(studentId, groupId, role, joinedDate)
  PK:     {studentId, groupId}
  FK:     studentId → Student.studentId
  FK:     groupId   → StudyGroup.groupId

Attendance(studentId, sessionId, present, attendanceNote)
  PK:     {studentId, sessionId}
  FK:     studentId → Student.studentId
  FK:     sessionId → Session.sessionId

SessionTopic(sessionId, topicId)
  PK:     {sessionId, topicId}
  FK:     sessionId → Session.sessionId
  FK:     topicId   → Topic.topicId
```

---

## 2. BCNF Definition

**Boyce-Codd Normal Form (BCNF):** A relation R is in BCNF if and only if for every non-trivial functional dependency X → Y in R, X is a superkey of R.

- A **functional dependency** X → Y is *non-trivial* if Y ⊄ X.
- A **superkey** is any set of attributes whose closure includes all attributes of R (i.e., it uniquely identifies every tuple).
- BCNF subsumes 3NF: if all non-trivial determinants are superkeys, there can be no transitive or partial dependencies on any key.

Helpful Source: https://en.wikipedia.org/wiki/Boyce%E2%80%93Codd_normal_form
---

## 3. BCNF Proofs

### 3.1 Student

**Attributes:** {studentId, name, email, gradYear}

**Functional Dependencies:**
- studentId → name, email, gradYear
- email → studentId, name, gradYear

**Candidate Keys:** {studentId}, {email}
(Both are minimal superkeys — removing any attribute breaks uniqueness.)

**BCNF Check:**
| FD | Determinant | Is determinant a superkey? |
|---|---|---|
| studentId → name, email, gradYear | {studentId} | Yes — candidate key |
| email → studentId, name, gradYear | {email} | Yes — candidate key |

All non-trivial FDs have superkey determinants. **Student is in BCNF. ✓**

---

### 3.2 StudyGroup

**Attributes:** {groupId, groupName, description, courseCode}

**Functional Dependencies:**
- groupId → groupName, description, courseCode

**Candidate Keys:** {groupId}

**BCNF Check:**
| FD | Determinant | Is determinant a superkey? |
|---|---|---|
| groupId → groupName, description, courseCode | {groupId} | Yes — candidate key |

Note: groupName is not necessarily unique (two groups could share a name), and courseCode is optional, so neither forms an alternate key.

All non-trivial FDs have superkey determinants. **StudyGroup is in BCNF. ✓**

---

### 3.3 Room

**Attributes:** {roomId, buildingName, roomNumber}

**Functional Dependencies:**
- roomId → buildingName, roomNumber
- (buildingName, roomNumber) → roomId

**Candidate Keys:** {roomId}, {buildingName, roomNumber}
(The composite {buildingName, roomNumber} is a candidate key enforced by the UNIQUE constraint — no two rooms in the same building share a room number.)

**BCNF Check:**
| FD | Determinant | Is determinant a superkey? |
|---|---|---|
| roomId → buildingName, roomNumber | {roomId} | Yes — candidate key |
| (buildingName, roomNumber) → roomId | {buildingName, roomNumber} | Yes — candidate key |

All non-trivial FDs have superkey determinants. **Room is in BCNF. ✓**

---

### 3.4 Topic

**Attributes:** {topicId, topicName}

**Functional Dependencies:**
- topicId → topicName
- topicName → topicId

**Candidate Keys:** {topicId}, {topicName}
(topicName is unique per the UNIQUE constraint, so it is a candidate key.)

**BCNF Check:**
| FD | Determinant | Is determinant a superkey? |
|---|---|---|
| topicId → topicName | {topicId} | Yes — candidate key |
| topicName → topicId | {topicName} | Yes — candidate key |

All non-trivial FDs have superkey determinants. **Topic is in BCNF. ✓**

---

### 3.5 Session

**Attributes:** {sessionId, groupId, roomId, title, startTime, endTime}

**Functional Dependencies:**
- sessionId → groupId, roomId, title, startTime, endTime

**Candidate Keys:** {sessionId}

**BCNF Check:**
| FD | Determinant | Is determinant a superkey? |
|---|---|---|
| sessionId → groupId, roomId, title, startTime, endTime | {sessionId} | Yes — candidate key |

Note: (groupId, startTime) does not determine sessionId because a group could theoretically host multiple sessions at the same start time (different rooms). No alternate superkeys exist beyond {sessionId}.

All non-trivial FDs have superkey determinants. **Session is in BCNF. ✓**

---

### 3.6 Membership

**Attributes:** {studentId, groupId, role, joinedDate}

**Functional Dependencies:**
- (studentId, groupId) → role, joinedDate

**Candidate Keys:** {studentId, groupId}

**BCNF Check:**
| FD | Determinant | Is determinant a superkey? |
|---|---|---|
| (studentId, groupId) → role, joinedDate | {studentId, groupId} | Yes — candidate key (composite PK) |

There are no partial dependencies (role and joinedDate depend on the full composite key, not on studentId or groupId alone). There are no transitive dependencies.

All non-trivial FDs have superkey determinants. **Membership is in BCNF. ✓**

---

### 3.7 Attendance

**Attributes:** {studentId, sessionId, present, attendanceNote}

**Functional Dependencies:**
- (studentId, sessionId) → present, attendanceNote

**Candidate Keys:** {studentId, sessionId}

**BCNF Check:**
| FD | Determinant | Is determinant a superkey? |
|---|---|---|
| (studentId, sessionId) → present, attendanceNote | {studentId, sessionId} | Yes — candidate key (composite PK) |

There are no partial dependencies (present and attendanceNote each require knowledge of both which student and which session — neither attribute can be determined from studentId or sessionId alone). There are no transitive dependencies.

All non-trivial FDs have superkey determinants. **Attendance is in BCNF. ✓**

---

### 3.8 SessionTopic

**Attributes:** {sessionId, topicId}

**Functional Dependencies:**
- None beyond trivial (X → X) dependencies.

**Candidate Keys:** {sessionId, topicId}

**BCNF Check:**
SessionTopic is a pure junction table with no non-key attributes. Every attribute is part of the primary key. Since there are no non-trivial functional dependencies, BCNF holds vacuously — there is no FD of the form X → Y where Y ⊄ X and X is not a superkey.

**SessionTopic is in BCNF. ✓**

---

## 4. Summary

| Relation | Candidate Key(s) | Non-trivial FDs | BCNF? |
|---|---|---|---|
| Student | {studentId}, {email} | studentId → ..., email → ... | ✓ |
| StudyGroup | {groupId} | groupId → ... | ✓ |
| Room | {roomId}, {buildingName, roomNumber} | roomId → ..., (bldg,room) → ... | ✓ |
| Topic | {topicId}, {topicName} | topicId → ..., topicName → ... | ✓ |
| Session | {sessionId} | sessionId → ... | ✓ |
| Membership | {studentId, groupId} | (studentId, groupId) → ... | ✓ |
| Attendance | {studentId, sessionId} | (studentId, sessionId) → ... | ✓ |
| SessionTopic | {sessionId, topicId} | none (all attributes are key) | ✓ |

All eight relations satisfy BCNF. The schema was designed to avoid BCNF violations from the outset by:
1. Decomposing all many-to-many relationships into junction tables (Membership, Attendance, SessionTopic).
2. Assigning surrogate PKs to entities with no natural single-attribute key (Session, Room via roomId).
3. Isolating repeated descriptive data into its own relation (Topic) rather than embedding topic strings directly in SessionTopic.
