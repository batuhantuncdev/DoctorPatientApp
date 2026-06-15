const express = require('express');
const patientRouter = express.Router();
const uuid = require('uuid');

const db = require('../lib/db.js');
const userMiddleware = require('../middleware/users.js');

// http://localhost:3000/api/patient/getPatientList
patientRouter.get('/getPatientList',  userMiddleware.isLoggedIn, (req, res, next) => {
    db.query(`SELECT * FROM patient;`, (err, result) => { 
        if (err) {
            throw err;
            return res.status(400).send({
                message: err,
            });
        }
        if (!result.length) {
            return res.status(500).send({
                message: 'Please check backend configurations'
            })
        }
        
        return res.status(200).send({
            message: "Success",
            result: result
        })
    });
});

// http://localhost:3000/api/patient/getPatient
patientRouter.get('/getPatient',  userMiddleware.isLoggedIn, (req, res, next) => {
    console.log(req.query)
    db.query(`SELECT * FROM patient WHERE username = ${db.escape(req.query.username)};`, (err, result) => { 
        if (err) {
            throw err;
            return res.status(400).send({
                message: err,
            });
        }
        if (!result.length) {
            return res.status(400).send({
                message: 'Please give the correct username'
            })
        }
        
        return res.status(200).send({
            message: result
        })
    });
});

module.exports = patientRouter;