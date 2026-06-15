const req = require('express/lib/request');
const res = require('express/lib/response');
const jwt = require('jsonwebtoken');

module.exports = {
    validateRegister: (req, res, next) => {
        // username min length 3
        if(!req.body.username || req.body.username.length < 3) {
            return res.status(400).send({
                message: "Please enter a username with min. 3 chars",
            });
        }
        // password min 6 characters
        if(!req.body.password || req.body.password.length < 6) {
            return res.status(400).send({
                message: "Please enter a password with min. 6 chars",
            });
        }
        // password (repeat) validation must match
        if(!req.body.passwordRepeat || req.body.password != req.body.passwordRepeat) {
            return res.status(400).send({
                message: "Both passwords must match",
            });
        }
        // usertype should be Patient or Doctor
        if(!req.body.userType === 'DOCTOR' || !req.body.userType === 'PATIENT') {
            return res.status(400).send({
                message: "User type should be DOCTOR or PATIENT",
            });
        }
        next();
    },
    isLoggedIn: (req,res,next) => {
        if(!req.headers.authorization) {
            return res.status(400).send({
                message: "Your session is not valid!"
            });
        }
        try {
            const authHeader = req.headers.authorization;
            // Bearer aaaaaxweasad
            const token = authHeader.split(' ')[1];
            req.userData = jwt.verify(token, 'SECRETKEY');
            next();
        } catch(err) {
            return res.status(400).send({
                message: "Your session is not valid!"
            })
        }
    },
}