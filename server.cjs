const express = require('express');
const mysql = require('mysql');
const bodyParser = require('body-parser');
const bcrypt = require('bcrypt');
const session = require('express-session');

const app = express();

// Konfigurasi EJS
app.set('view engine', 'ejs');
app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.static('public'));
app.use(express.urlencoded({ extended: true }));
// Middleware untuk session
app.use(session({
    secret: 'mysecret',
    resave: false,
    saveUninitialized: true
}));

// Konfigurasi MySQL
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'navtrip'
});

// Koneksi ke database
db.connect((err) => {
    if (err) throw err;
    console.log('Database connected!');
});

// Route untuk homepage
app.get('/', (req, res) => {
    const user = req.session.user;
    res.render('index', { user });
});

// Route untuk halaman registrasi
app.get('/register', (req, res) => {
    res.render('register');
});

// Route untuk memproses registrasi
app.post('/register', (req, res) => {
    const { name, email, password, confirmPassword } = req.body;

    // Validasi: Password dan Confirm Password harus sama
    if (password !== confirmPassword) {
        return res.render('register', { error: '*Passwords do not match!' });
    }
    // Periksa apakah email sudah digunakan
    const checkEmailSql = "SELECT * FROM users WHERE email = ?";
    db.query(checkEmailSql, [email], (err, results) => {
        if (err) {
            console.error(err);
            return res.render('register', { error: '*An error occurred. Please try again.' });
        }

        if (results.length > 0) {
            // Jika email sudah ada
            return res.render('register', { error: '*Email is already registered!' });
        }

        // Enkripsi password
        const hashedPassword = bcrypt.hashSync(password, 10);

        // Simpan ke database
        const insertUserSql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
        db.query(insertUserSql, [name, email, hashedPassword], (err) => {
            if (err) {
                console.error(err);
                return res.render('register', { error: '*Data yang dimasukkan tidak valid atau sudah ada!' });
            }
            res.redirect('/login');
        });
    });
});
// Route untuk halaman login
app.get('/login', (req, res) => {
    res.render('login');
});

//Route untuk ke Profile Page
app.get('/profile', (req, res) => {
    if (!req.session.user) {
        return res.redirect('/login');
    }
    const user = req.session.user;
    res.render('profile', { user });

});

// Route untuk memproses login
app.post('/login', (req, res) => {
    const { email, password } = req.body;

    const sql = "SELECT * FROM users WHERE email = ?";
    db.query(sql, [email], (err, results) => {
        if (err) {
            console.error(err);
            return res.render('login', { error: '*An error occurred. Please try again.' });
        }

        if (results.length > 0) {
            const user = results[0];
            if (bcrypt.compareSync(password, user.password)) {
                req.session.user = user;
                return res.redirect('/');
            } else {
                return res.render('login', { error: '*Incorrect password. Please try again.' });
            }
        } else {
            return res.render('login', { error: '*Email not found. Please register first.' });
        }
    });
});

// Route untuk menambahkan ke favorit
app.post('/add-favorite', (req, res) => {
    if (!req.session.user) {
        return res.redirect('/login'); // Redirect ke login jika user tidak login
    }

    const userId = req.session.user.id_user;
    const destinationId = req.body.destination_id;
    const redirectTo = req.body.redirect_to || '/destinations';

    const sql = "INSERT INTO favorites (user_id, destination_id) VALUES (?, ?)";
    db.query(sql, [userId, destinationId], (err) => {
        if (err) {
            console.error(err);
            return res.redirect(redirectTo);
        }
        res.redirect(redirectTo);
    });
});

// Route untuk halaman favorit
app.get('/favorites', (req, res) => {
    if (!req.session.user) {
        return res.redirect('/login'); // Redirect ke login jika user tidak login
    }

    const userId = req.session.user.id_user;
    const sql = "SELECT d.* FROM favorites f JOIN destinations d ON f.destination_id = d.id WHERE f.user_id = ?";

    db.query(sql, [userId], (err, results) => {
        if (err) throw err;
        res.render('favorites', { favorites: results, user: req.session.user });
    });
});


// Route untuk menghapus favorit berdasarkan destination_id
app.post('/remove-favorite', (req, res) => {
    const destinationId = req.body.destination_id;
    const userId = req.session.user.id_user;

    console.log("Menghapus favorit dengan ID:", destinationId);

    const sql = "DELETE FROM favorites WHERE destination_id = ? AND user_id = ?";
    db.query(sql, [destinationId, userId], (err, result) => {
        if (err) {
            console.error("Error saat menghapus favorit:", err);
            return res.status(500).send("Terjadi kesalahan saat menghapus favorit.");
        }

        if (result.affectedRows === 0) {
            console.log("Favorit tidak ditemukan atau sudah dihapus.");
            return res.status(404).send("Favorit tidak ditemukan atau sudah dihapus.");
        }

        console.log("Favorit dihapus dengan sukses.");
        res.redirect('/favorites');
    });
});


// Route untuk menampilkan detail destinasi
app.get('/destination/:name', (req, res) => {
    const destinationName = decodeURIComponent(req.params.name);

    const sql = "SELECT * FROM destinations WHERE nama = ?";
    db.query(sql, [destinationName], (err, results) => {
        if (err) {
            console.error(err);
            return res.redirect('/destinations');
        }

        if (results.length > 0) {
            const destination = results[0];
            const user = req.session.user;
            res.render('destination_detail', { destination, user });
        } else {
            res.status(404).send('Destinasi tidak ditemukan');
        }
    });
});

// Route untuk list destinations
app.get('/destinations', (req, res) => {
    db.query('SELECT * FROM destinations', (err, results) => {
        if (err) throw err;
        const user = req.session.user;
        res.render('destinations', { destinations: results, user });
    });
});


// Route untuk logout
app.get('/logout', (req, res) => {
    req.session.destroy();
    res.redirect('/');
});

// Route untuk memproses pencarian
app.get('/search', (req, res) => {
    const query = req.query.query;

    // SQL yang memeriksa baik nama maupun alamat
    const sql = "SELECT * FROM destinations WHERE nama LIKE ? OR alamat LIKE ?";
    db.query(sql, [`%${query}%`, `%${query}%`], (err, results) => {
        if (err) throw err;
        const user = req.session.user;
        res.render('search_results', { results, user, query });
    });
});

app.get('/search-results', (req, res) => {
    const query = req.query.query; // Mengambil query pencarian
    searchDestinations(query)
        .then(results => {
            res.render('search-results', { results, query });
        })
        .catch(err => {
            console.error(err);
            res.status(500).send('Terjadi kesalahan saat pencarian');
        });
});


app.listen(3001, () => {
    console.log('Server is running on http://localhost:3001');
});