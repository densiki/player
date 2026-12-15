const express = require('express');
const pool = require('./db');

const app = express();
const port = process.env.PORT || 3000;

app.use(express.json());


app.get('/', (req, res) => res.send('Hello, player!'));

app.get('/tracks', async (req, res) => {
  try {
    const [rows] = await pool.query(
      'SELECT t.id, t.title, t.duration_sec, t.file_url, a.name AS artist ' +
      'FROM tracks t JOIN artists a ON a.id = t.artist_id ' +
      'ORDER BY t.id'
    );
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error' });
  }
});

app.get('/tracks/:id', async (req, res) => {
  const id = Number(req.params.id);
  if (!Number.isInteger(id)) {
    return res.status(400).json({ error: 'Invalid id' });
  }
  try {
    const [rows] = await pool.query(
      'SELECT t.id, t.title, t.duration_sec, t.file_url, a.name AS artist ' +
      'FROM tracks t JOIN artists a ON a.id = t.artist_id WHERE t.id = ?',
      [id]
    );
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Not found' });
    }
    res.json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Database error' });
  }
});

app.listen(port, () => console.log(`Server on port ${port}`));
