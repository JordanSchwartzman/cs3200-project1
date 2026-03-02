const express = require('express');
const router  = express.Router();
const db      = require('../db');

// LIST
router.get('/', (req, res) => {
  db.all('SELECT * FROM StudyGroup ORDER BY groupId', [], (err, groups) => {
    if (err) return res.status(500).send(err.message);
    res.render('studyGroups/index', { groups });
  });
});

// NEW form
router.get('/new', (req, res) => {
  res.render('studyGroups/new');
});

// CREATE
router.post('/', (req, res) => {
  const { groupName, description, courseCode } = req.body;
  const sql = 'INSERT INTO StudyGroup (groupName, description, courseCode) VALUES (?, ?, ?)';
  db.run(sql, [groupName, description, courseCode || null], function (err) {
    if (err) return res.status(500).send(err.message);
    res.redirect('/groups');
  });
});

// EDIT form
router.get('/:id/edit', (req, res) => {
  db.get('SELECT * FROM StudyGroup WHERE groupId = ?', [req.params.id], (err, group) => {
    if (err) return res.status(500).send(err.message);
    if (!group) return res.status(404).send('Group not found');
    res.render('studyGroups/edit', { group });
  });
});

// UPDATE
router.put('/:id', (req, res) => {
  const { groupName, description, courseCode } = req.body;
  const sql = 'UPDATE StudyGroup SET groupName=?, description=?, courseCode=? WHERE groupId=?';
  db.run(sql, [groupName, description, courseCode || null, req.params.id], (err) => {
    if (err) return res.status(500).send(err.message);
    res.redirect('/groups');
  });
});

// DELETE
router.delete('/:id', (req, res) => {
  db.run('DELETE FROM StudyGroup WHERE groupId = ?', [req.params.id], (err) => {
    if (err) return res.status(500).send(err.message);
    res.redirect('/groups');
  });
});

module.exports = router;
