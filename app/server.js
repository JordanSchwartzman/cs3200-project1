const express        = require('express');
const methodOverride = require('method-override');
const path           = require('path');

const app = express();

// View engine
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

// Middleware
app.use(express.urlencoded({ extended: true }));
app.use(methodOverride('_method'));

// Routes
app.use('/groups',   require('./routes/studyGroups'));
app.use('/sessions', require('./routes/sessions'));

// Root redirect
app.get('/', (req, res) => res.redirect('/groups'));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Study Group app running at http://localhost:${PORT}`);
});
