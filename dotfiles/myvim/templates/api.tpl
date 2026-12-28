const express = require('express');
const app = express();
app.use(express.json());

// {{*cursor*}}
app.get('/api/health', (req, res) => res.json({ status: 'OK' }));

app.listen(3000, () => console.log('REST API started'));
{{*end*}}