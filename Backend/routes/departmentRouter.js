const express = require('express');
const departmentRouter = express.Router();
const uuid = require('uuid');

const db = require('../lib/db.js');
const userMiddleware = require('../middleware/users.js');

// http://localhost:3000/api/department/getDepartmentList
departmentRouter.get('/getDepartmentList',  userMiddleware.isLoggedIn, (req, res, next) => {
    db.query(`SELECT * FROM department;`, (err, result) => { 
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
            message: result
        })
    });
});

module.exports = departmentRouter;