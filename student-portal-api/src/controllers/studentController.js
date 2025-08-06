// src/controllers/studentController.js
import { pool } from '../db.js';

// GET /api/students
export const getAllStudents = async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM Student');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while fetching students.' });
  }
};

// GET /api/students/:id
export const getStudentById = async (req, res) => {
  const { id } = req.params;
  try {
    const [rows] = await pool.query('SELECT * FROM Student WHERE student_id = ?', [id]);
    if (rows.length === 0) return res.status(404).json({ error: 'Student not found.' });
    res.json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while fetching the student.' });
  }
};

// POST /api/students
export const createStudent = async (req, res) => {
  const {
    user_id,
    first_name,
    last_name,
    date_of_birth,
    gender,
    email,
    phone,
    admission_date,
    graduation_date
  } = req.body;

  try {
    const [result] = await pool.query(
      `INSERT INTO Student 
       (user_id, first_name, last_name, date_of_birth, gender, email, phone, admission_date, graduation_date)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [user_id, first_name, last_name, date_of_birth, gender, email, phone, admission_date, graduation_date]
    );

    res.status(201).json({ student_id: result.insertId, ...req.body });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while creating student.' });
  }
};

// PUT /api/students/:id
export const updateStudent = async (req, res) => {
  const { id } = req.params;
  const updates = req.body;

  try {
    const [result] = await pool.query(
      `UPDATE Student SET 
        first_name = ?,
        last_name  = ?,
        date_of_birth = ?,
        gender     = ?,
        email      = ?,
        phone      = ?,
        admission_date = ?,
        graduation_date= ?
       WHERE student_id = ?`,
      [
        updates.first_name,
        updates.last_name,
        updates.date_of_birth,
        updates.gender,
        updates.email,
        updates.phone,
        updates.admission_date,
        updates.graduation_date,
        id
      ]
    );

    if (result.affectedRows === 0) return res.status(404).json({ error: 'Student not found.' });
    res.json({ student_id: Number(id), ...updates });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while updating student.' });
  }
};

// DELETE /api/students/:id
export const deleteStudent = async (req, res) => {
  const { id } = req.params;
  try {
    const [result] = await pool.query('DELETE FROM Student WHERE student_id = ?', [id]);
    if (result.affectedRows === 0) return res.status(404).json({ error: 'Student not found.' });
    res.status(204).send();
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while deleting student.' });
  }
};

