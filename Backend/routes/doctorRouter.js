const { response } = require('express');
const express = require('express');
const doctorRouter = express.Router();

const db = require('../lib/db.js');
const userMiddleware = require('../middleware/users.js');

// http://localhost:3000/api/doctor/getDoctorList
doctorRouter.get('/getDoctorList',  userMiddleware.isLoggedIn, (req, res, next) => {
    db.query(`SELECT * FROM doctor;`, (err, result) => { 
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

// http://localhost:3000/api/doctor/getDoctor
doctorRouter.get('/getDoctor',  userMiddleware.isLoggedIn, (req, res, next) => {
    console.log(req.query)
    db.query(`SELECT * FROM doctor WHERE username = ${db.escape(req.query.username)};`, (err, result) => { 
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

// http://localhost:3000/api/doctor/getDoctorWithExpertness
doctorRouter.get('/getDoctorWithExpertness',  userMiddleware.isLoggedIn, (req, res, next) => {
    console.log(req.query)
    db.query(`SELECT * FROM doctor WHERE expertness = ${db.escape(req.query.expertness)};`, (err, result) => { 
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

module.exports = doctorRouter;