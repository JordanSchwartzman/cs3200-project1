const express = require('express');
const router  = express.Router();
const db      = require('../db');

// LIST (optionally filtered by groupId query param)
router.get('/', (req, res) => {
  const { groupId } = req.query;
  let sql    = `SELECT se.*, sg.groupName, r.buildingName, r.roomNumber
                FROM Session se
                JOIN StudyGroup sg ON se.groupId = sg.groupId
                JOIN Room       r  ON se.roomId  = r.roomId`;
  const params = [];
  if (groupId) {
    sql += ' WHERE se.groupId = ?';
    params.push(groupId);
  }
  sql += ' ORDER BY se.startTime';

  db.all(sql, params, (err, sessions) => {
    if (err) return res.status(500).send(err.message);
    db.all('SELECT * FROM StudyGroup ORDER BY groupName', [], (err2, groups) => {
      if (err2) return res.status(500).send(err2.message);
      res.render('sessions/index', { sessions, groups, selectedGroupId: groupId || '' });
    });
  });
});

// NEW form
router.get('/new', (req, res) => {
  db.all('SELECT * FROM StudyGroup ORDER BY groupName', [], (err, groups) => {
    if (err) return res.status(500).send(err.message);
    db.all('SELECT * FROM Room ORDER BY buildingName, roomNumber', [], (err2, rooms) => {
      if (err2) return res.status(500).send(err2.message);
      res.render('sessions/new', { groups, rooms });
    });
  });
});

// CREATE
router.post('/', (req, res) => {
  const { groupId, roomId, title, startTime, endTime } = req.body;
  const sql = 'INSERT INTO Session (groupId, roomId, title, startTime, endTime) VALUES (?, ?, ?, ?, ?)';
  db.run(sql, [groupId, roomId, title, startTime, endTime], function (err) {
    if (err) return res.status(500).send(err.message);
    res.redirect('/sessions');
  });
});

// EDIT form
router.get('/:id/edit', (req, res) => {
  db.get('SELECT * FROM Session WHERE sessionId = ?', [req.params.id], (err, session) => {
    if (err) return res.status(500).send(err.message);
    if (!session) return res.status(404).send('Session not found');
    db.all('SELECT * FROM StudyGroup ORDER BY groupName', [], (err2, groups) => {
      if (err2) return res.status(500).send(err2.message);
      db.all('SELECT * FROM Room ORDER BY buildingName, roomNumber', [], (err3, rooms) => {
        if (err3) return res.status(500).send(err3.message);
        res.render('sessions/edit', { session, groups, rooms });
      });
    });
  });
});

// UPDATE
router.put('/:id', (req, res) => {
  const { groupId, roomId, title, startTime, endTime } = req.body;
  const sql = 'UPDATE Session SET groupId=?, roomId=?, title=?, startTime=?, endTime=? WHERE sessionId=?';
  db.run(sql, [groupId, roomId, title, startTime, endTime, req.params.id], (err) => {
    if (err) return res.status(500).send(err.message);
    res.redirect('/sessions');
  });
});

// DELETE
router.delete('/:id', (req, res) => {
  db.run('DELETE FROM Session WHERE sessionId = ?', [req.params.id], (err) => {
    if (err) return res.status(500).send(err.message);
    res.redirect('/sessions');
  });
});

module.exports = router;
