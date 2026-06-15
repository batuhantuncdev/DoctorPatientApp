const mysql = require('mysql');

const connection = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    database: 'APP_DOCTOR',
    password: 'Yasakbolge1.',
});

connection.connect();

module.exports = connection;