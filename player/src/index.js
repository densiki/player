const express = require('express');

const app = express();
const port = process.env.PORT || 4000; //стандартный порт

app.get('/', (req, res) => res.send('Hello, player!'));

app.listen(port, () => console.log());
app.get('/healt', (req, res) => res.json({ status: 'ok', uptime: process.uptime() }));
app.get('/about', (req, res) => res.send('About'));
const { version } = require('../package.json');
app.get('/version', (req, res) => res.json({ version }));
