const express = require('express');
const userRouter = express.Router();
const uuid = require('uuid');
const fs = require('fs');

const db = require('../lib/db.js');
const userMiddleware = require('../middleware/users.js');

const multer = require('multer');

const storage = multer.diskStorage({
    destination: function(req, file, cb) {
        console.log(req.query.userId)
        cb(null, './uploads/');
    },
    filename: function(req, file, cb) {
        cb(null, file.originalname);
    }
});

const fileFilter=(req,file,cb)=> {
    if(file.mimetype === 'image/jpeg' || file.mimetype === 'image/jpg' || file.mimetype === 'image/png') {
        cb(null, true);
    } else {
        cb(null, false);
    }
}

var upload = multer({storage: storage, fileFilter: fileFilter});


// http://localhost:3000/api/user/getUserList
userRouter.get('/getUserList',  userMiddleware.isLoggedIn, (req, res, next) => {
    db.query(`SELECT * FROM user;`, (err, result) => { 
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

userRouter.get('/getUser',  userMiddleware.isLoggedIn, (req, res, next) => {
    console.log(req.query)
    db.query(`SELECT * FROM user WHERE username = ${db.escape(req.query.username)};`, (err, result) => { 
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

userRouter.post('/updateUserWithProfilePhoto', upload.single('profileImage'), userMiddleware.isLoggedIn, (req, res, next) => {
    if(req.file){
        const filePath=req.file.path;
        res.status(200).send({
            message: "Success",
            result: req.file,filePath
        })
    } else {
        res.status(500).send({
            message: "Unexpected error ",
            result: "Error"
        })
    }
});

userRouter.get('/getProfilePhoto', upload.single('profileImage'), userMiddleware.isLoggedIn, (req, res, next) => {
    console.log(req.file);
    userId = req.body.userId;

    if(req.file){
        const pathName=req.file.path;
        res.status(200).send({
            message: "Success",
            result: req.file,pathName
        })
    }
});


module.exports = userRouter;