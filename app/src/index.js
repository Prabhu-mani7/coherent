const express = require('express');
const app = express();
const port = process.env.PORT || 8080;


app.get('/api/hello', (req, res) => {
res.json({ message: 'Hello from AKS! ', ts: new Date().toISOString() });
});


app.listen(port, () => console.log(Service listening on ${port}));