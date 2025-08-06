
import express from 'express';
import dotenv from 'dotenv';
import studentRoutes from './routes/students.js';
import classRouter   from './routes/classes.js';
import enrollmentRouter from './routes/enrollments.js';

dotenv.config();

const app = express();
app.use(express.json());

// Simple health-check
app.get('/', (req, res) => {
  res.json({ message: 'Student Records API is up and running!' });
});

// TODO: mount routes here, e.g. app.use('/api/auth', authRoutes);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 Server listening on http://localhost:${PORT}`);
});


app.use('/api/students', studentRoutes);
app.use('/api/classes',  classRouter);

app.use('/api/enrollments', enrollmentRouter);
