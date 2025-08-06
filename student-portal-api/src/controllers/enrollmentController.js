// src/controllers/enrollmentController.js
import { pool } from '../db.js';

export const getAllEnrollments = async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM Enrollment');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while fetching enrollments.' });
  }
};

export const getEnrollmentById = async (req, res) => {
  const { id } = req.params;
  try {
    const [rows] = await pool.query('SELECT * FROM Enrollment WHERE enrollment_id = ?', [id]);
    if (rows.length === 0) return res.status(404).json({ error: 'Enrollment not found.' });
    res.json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while fetching the enrollment.' });
  }
};

export const createEnrollment = async (req, res) => {
  const { student_id, class_id, enrollment_date, status } = req.body;
  try {
    const [result] = await pool.query(
      'INSERT INTO Enrollment (student_id, class_id, enrollment_date, status) VALUES (?, ?, ?, ?)',
      [student_id, class_id, enrollment_date, status]
    );
    res.status(201).json({ enrollment_id: result.insertId, ...req.body });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while creating enrollment.' });
  }
};

export const updateEnrollment = async (req, res) => {
  const { id } = req.params;
  const updates = req.body;
  try {
    const [result] = await pool.query(
      'UPDATE Enrollment SET student_id = ?, class_id = ?, enrollment_date = ?, status = ? WHERE enrollment_id = ?',
      [updates.student_id, updates.class_id, updates.enrollment_date, updates.status, id]
    );
    if (result.affectedRows === 0) return res.status(404).json({ error: 'Enrollment not found.' });
    res.json({ enrollment_id: Number(id), ...updates });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while updating enrollment.' });
  }
};

export const deleteEnrollment = async (req, res) => {
  const { id } = req.params;
  try {
    const [result] = await pool.query('DELETE FROM Enrollment WHERE enrollment_id = ?', [id]);
    if (result.affectedRows === 0) return res.status(404).json({ error: 'Enrollment not found.' });
    res.status(204).send();
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while deleting enrollment.' });
  }
};