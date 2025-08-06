// src/controllers/classController.js
import { pool } from '../db.js';

export const getAllClasses = async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM Class');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while fetching classes.' });
  }
};

export const getClassById = async (req, res) => {
  const { id } = req.params;
  try {
    const [rows] = await pool.query('SELECT * FROM Class WHERE class_id = ?', [id]);
    if (rows.length === 0) return res.status(404).json({ error: 'Class not found.' });
    res.json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while fetching the class.' });
  }
};

export const createClass = async (req, res) => {
  const { teacher_id, name, description, level, academic_year } = req.body;
  try {
    const [result] = await pool.query(
      `INSERT INTO Class (teacher_id, name, description, level, academic_year)
       VALUES (?, ?, ?, ?, ?)`,
      [teacher_id, name, description, level, academic_year]
    );
    res.status(201).json({ class_id: result.insertId, ...req.body });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while creating class.' });
  }
};

export const updateClass = async (req, res) => {
  const { id } = req.params;
  const updates = req.body;
  try {
    const [result] = await pool.query(
      `UPDATE Class SET teacher_id=?, name=?, description=?, level=?, academic_year=? WHERE class_id=?`,
      [updates.teacher_id, updates.name, updates.description, updates.level, updates.academic_year, id]
    );
    if (result.affectedRows === 0) return res.status(404).json({ error: 'Class not found.' });
    res.json({ class_id: Number(id), ...updates });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while updating class.' });
  }
};

export const deleteClass = async (req, res) => {
  const { id } = req.params;
  try {
    const [result] = await pool.query('DELETE FROM Class WHERE class_id = ?', [id]);
    if (result.affectedRows === 0) return res.status(404).json({ error: 'Class not found.' });
    res.status(204).send();
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error while deleting class.' });
  }
};
