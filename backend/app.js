const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();

app.use(cors());
app.use(express.json());

const pool = require('./db');
pool.query('SELECT NOW()', (err, res) => {
  if (err) console.error('DB connection error:', err);
  else console.log('DB connected:', res.rows[0].now);
});

app.get('/', (req, res) => {
  res.json({ message: 'Manga Platform API running' });
});

const authRoutes = require('./routes/auth');
app.use('/api/auth', authRoutes);

module.exports = app; 