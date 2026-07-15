const express = require('express');
const app = express();
const path = require('path');
const PORT = process.env.PORT || 8080; // Azure يفضل المنفذ 8080 أو المنفذ الافتراضي

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

let expenses = [
    { id: 1, name: "Spesa (بقالة)", amount: 45 },
    { id: 2, name: "Abbonamento Internet (إنترنت)", amount: 29 }
];

app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'index.html'));
});

app.get('/api/expenses', (req, res) => {
    res.json(expenses);
});

app.post('/api/expenses', (req, res) => {
    const { name, amount } = req.body;
    if (name && amount) {
        expenses.push({
            id: expenses.length + 1,
            name,
            amount: parseFloat(amount)
        });
    }
    res.redirect('/');
});

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});