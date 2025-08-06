// src/routes/classes.js
import { Router } from 'express';
import {
  getAllClasses,
  getClassById,
  createClass,
  updateClass,
  deleteClass
} from '../controllers/classController.js';

const classRouter = Router();

classRouter.get('/', getAllClasses);
classRouter.get('/:id', getClassById);
classRouter.post('/', createClass);
classRouter.put('/:id', updateClass);
classRouter.delete('/:id', deleteClass);

export default classRouter;
