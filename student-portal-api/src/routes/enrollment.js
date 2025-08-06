// src/routes/enrollments.js
import { Router } from 'express';
import {
  getAllEnrollments,
  getEnrollmentById,
  createEnrollment,
  updateEnrollment,
  deleteEnrollment
} from '../controllers/enrollmentController.js';

const enrollmentRouter = Router();

enrollmentRouter.get('/', getAllEnrollments);
enrollmentRouter.get('/:id', getEnrollmentById);
enrollmentRouter.post('/', createEnrollment);
enrollmentRouter.put('/:id', updateEnrollment);
enrollmentRouter.delete('/:id', deleteEnrollment);

export default enrollmentRouter;