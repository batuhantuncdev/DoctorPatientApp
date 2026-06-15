const express = require('express');
const authenticationRouter = express.Router();
const bcrypt = require('bcryptjs')
const jwt = require('jsonwebtoken');
const uuid = require('uuid');
const fs = require('fs');

const db = require('../lib/db.js');
const userMiddleware = require('../middleware/users.js');

// http://localhost:3000/api/sign-up
authenticationRouter.post('/signUp', userMiddleware.validateRegister, (req, res, next) => {
    db.query(`SELECT id FROM User WHERE username = '${req.body.username}'`, (err, result) => {
        if(result && result.length) { // error
            return res.status(409).send({
                message: 'This username is already in use!'
            });
        } else { // username not in use
            bcrypt.hash(req.body.password, 10, (err, hash) => {
                if(err) {
                    throw err;
                    return res.status(500).send({
                        message: err
                    });
                } else {
                    console.log('Gelen Istekteki kullanici tipi' + req.body.userType)

                    if(req.body.userType === "PATIENT" || req.body.userType === "DOCTOR") {
                        const toInsertUserId = uuid.v4();
                        db.query(`INSERT INTO user (id, username, password, usertype, registeredtime, isonline) VALUES ('${toInsertUserId}','${req.body.username}', '${hash}', '${req.body.userType}', now(), false);`, 
                        (err, result) => {
                        if (err) {
                            throw err;
                            return res.status(400).send({
                                message: err,
                            });
                        }  

                        fs.copyFile('./uploads/profileImage.png', './uploads/' +toInsertUserId+ '-profileImage.png', (err) => {
                            if (err) throw err;
                            console.log('/uploads/profileImage.png was copied to /uploads/' +toInsertUserId+ '-profileImage.png');
                        });
                           
                        if(req.body.userType === "PATIENT") {
                            db.query(`INSERT INTO patient (id, userId, username, usertype, gender, fullname, isOnline) VALUES ('${uuid.v4()}', 
                            '${toInsertUserId}', 
                            '${req.body.username}', 
                            '${req.body.userType}', 
                            '${req.body.gender}', 
                            '${req.body.fullname}', false);`,(err, result) => {
                                if (err) {
                                    throw err;
                                    return res.status(400).send({
                                        message: err,
                                    });
                                } else {
                                    return res.status(201).send({
                                        message: 'Success',
                                    })
                                }
                            })
                        } else if (req.body.userType === "DOCTOR") {
                            console.log('Kullanici Tipi doctor')
                            db.query(`INSERT INTO doctor (id, userId, username, usertype, departmentId, departmentName, gender, expertness, fullname, isOnline) VALUES ('${uuid.v4()}', 
                            '${toInsertUserId}', 
                            '${req.body.username}',
                            '${req.body.userType}',
                            '7d6bef5b-fce9-43bf-9fc2-f3207b6fb0df',
                            'Genel Cerrahi',
                            '${req.body.gender}',
                            'testExpertness',
                            '${req.body.fullname}', false);`,(err, result) => {
                                if (err) {
                                    throw err;
                                    return res.status(400).send({
                                        message: err,
                                    });
                                } else {
                                    return res.status(201).send({
                                        message: 'Success',
                                    })
                                }
                            })
                        } else {
                            console.log('Hatali Kullanici Tipi')
                            return res.status(400).send({
                                message: "Hatali Kullanici Tipi",
                            });
                        }
                        }
                    );
                    } else {
                        return res.status(400).send({
                            message: "Hatali Kullanici Tipi",
                        });
                    }
                    
                }
            })
        }
    });

});

// http://localhost:3000/api/login
authenticationRouter.post('/login', (req, res, next) => {
    db.query(`SELECT * FROM user WHERE username = ${db.escape(req.body.username)};`, (err, result) => {
        if (err) {
            throw err;
            return res.status(400).send({
                message: err,
            });
        }

        if (!result.length) {
            return res.status(400).send({
                message: 'Username or password incorrect!'
            })
        }

        bcrypt.compare(req.body.password, result[0]['password'], (bErr, bResult) => {
            if (bErr) {
                throw bErr;
                return res.status(400).send({
                    message: "Username or password incorrect!",
                });
            }
            if (bResult) { //password matched
                const token = jwt.sign({
                    username: result[0].username,
                    userId: result[0].id
                }, 'SECRETKEY', 
                    {expiresIn: '1d'} // 15 minutes for expiration date
                );
                db.query(`UPDATE User SET lastlogin = now(), isonline = true WHERE id = '${result[0].id}'`);
                db.query(`UPDATE Doctor SET isonline = true WHERE userId = '${result[0].id}'`);
                db.query(`UPDATE Patient SET isonline = true WHERE userId = '${result[0].id}'`);

                return res.status(200).send({
                    message: "Success",
                    token,
                    user: result[0]
                })
            }
            return res.status(401).send({
                message: "Username or password incorrect"
            })
        });
    });
});

// http://localhost:3000/api/logout
authenticationRouter.post('/logout', (req, res, next) => {
    db.query(`SELECT * FROM user WHERE username = ${db.escape(req.body.username)};`, (err, result) => {
        if (err) {
            throw err;
            return res.status(400).send({
                message: err,
            });
        }
        if (!result.length) {
            return res.status(400).send({
                message: 'Username not found!'
            })
        } else {
            db.query(`UPDATE user SET isonline = false WHERE username = '${req.body.username}'`);
            db.query(`UPDATE patient SET isonline = false WHERE username = '${req.body.username}'`);
            db.query(`UPDATE doctor SET isonline = false WHERE username = '${req.body.username}'`);
            return res.status(200).send({
                message: "Logged Out!",
                user: result[0]
            })
        }
    });
});

// http://localhost:3000/api/secret-route
authenticationRouter.get('/secret-route',  userMiddleware.isLoggedIn, (req, res, next) => {
    console.log(req.userData)
    res.send('This is secret content!!');
});


module.exports = authenticationRouter;