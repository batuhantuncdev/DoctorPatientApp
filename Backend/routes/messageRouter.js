const express = require('express');
const messageRouter = express.Router();
const uuid = require('uuid');

const db = require('../lib/db.js');
const userMiddleware = require('../middleware/users.js');

const firebaseadmin = require('../lib/firebaseadmin.js');
const admin = require('firebase-admin');
const device1Token = 'duE-LtkrRgWXSolTnvZzDd:APA91bE5NcwIkcPWnK5CvMaJWUINoiissuweQu0VCz5xjIFRYozGZdghd3pvVeg0Mry23HFrhuU01kickrxDQpeWUGhAeZ2O4jpAIaEj_KS4ecefYZ1nMivJ0U_QJxKINONzS3opUS4i';
const device2Token = 'dj0yAv51ShShn0nNBMxhWS:APA91bFW-aGMO4MEayZ3lQdF2wmvWUn6lqXlMtmTW2OrR28wwAn6PJUXByusCy8xwJrKfQul_z2plY65AcK-rHKs7VZ1x177Gbkwfg0eRa2qbNTrOurlyGUXb-1GvurwVb7g-TgYCIk1';

messageRouter.post('/firebase/notification', (req, res)=>{
    const registrationTokens = [
        device1Token,
        device2Token,
      ];
    const message = { 
        notification: {
            title: 'New Message',
            body: 'Just Testing222',
        },
        tokens: registrationTokens
    };
    console.log(message)
    sendPushNotification(req, res, message);
})

function sendPushNotification(req, res, message) {
    admin.messaging().sendMulticast(message).then((response) => {
        console.log('sent message:', message);
        console.log('sent message response::', response);
        return res.status(200).send({
            message: "Success",
            result: response
        })
    }).catch((error)=> {
        console.log('Error sending message:', error);
        return res.status(500).send({
            message: "Error",
            result: error
        })
    });
}

// http://localhost:3000/api/message/getMessageList
messageRouter.get('/getMessageList',  userMiddleware.isLoggedIn, (req, res, next) => {
    db.query(`SELECT * FROM message;`, (err, result) => { 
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

// http://localhost:3000/api/message/getMessageListWithReceiverId
messageRouter.get('/getMessageListWithReceiverId',  userMiddleware.isLoggedIn, (req, res, next) => {
    var listResult;
    db.query(`SELECT * FROM message WHERE messageReceiverId=${db.escape(req.query.receiverId)};`, (err, result) => { 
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
        listResult = result;
        db.query(`UPDATE Message SET isDelivered = true WHERE messageReceiverId = ${db.escape(req.query.receiverId)}`, (err, result2) => { 
            if (err) {
                throw err;
                return res.status(400).send({
                    message: err,
                });
            }
            return res.status(200).send({
                message: "Success",
                result: listResult
            })
        });
    });
});

// http://localhost:3000/api/message/getMessageListWithSenderId
messageRouter.get('/getMessageListWithSenderId',  userMiddleware.isLoggedIn, (req, res, next) => {
    console.log(`SELECT * FROM message WHERE messageSenderId=${db.escape(req.query.senderId)};`);
    db.query(`SELECT * FROM message WHERE messageSenderId=${db.escape(req.query.senderId)};`, (err, result) => { 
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

// http://localhost:3000/api/message/getMessageListWithReceiverId
messageRouter.get('/getMessageListWithSenderAndReceiverId',  userMiddleware.isLoggedIn, (req, res, next) => {
    var listResult;
    db.query(`SELECT * FROM message WHERE messageSenderId=${db.escape(req.query.senderId)} 
    and messageReceiverId=${db.escape(req.query.receiverId)} 
    or messageSenderId=${db.escape(req.query.receiverId)} 
    and messageReceiverId=${db.escape(req.query.senderId)} ORDER BY messageTime ASC;`, (err, result) => { 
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
        listResult = result;
        db.query(`UPDATE Message SET isDelivered = true WHERE messageReceiverId = ${db.escape(req.query.receiverId)}`, (err, result2) => { 
            if (err) {
                throw err;
                return res.status(400).send({
                    message: err,
                });
            }
            return res.status(200).send({
                message: "Success",
                result: listResult
            })
        });
    });
});

// http://localhost:3000/api/message/sendMessageToUser
messageRouter.post('/sendMessageToUser',  userMiddleware.isLoggedIn, (req, res, next) => {
    console.log("REQUEST sendMessageToUser")
    var messageSenderUserName = "";
    var messageReceiverUserName = "";

    db.query(`SELECT * FROM user WHERE id=${db.escape(req.body.messageReceiverId)};`, (err, result) => { 
        if (err) {
            throw err;
            return res.status(400).send({
                message: err,
            });
        }
        console.log('First Result: ' + JSON.stringify(result));
        messageReceiverUserName = result[0]['username'];

        db.query(`SELECT * FROM user WHERE id=${db.escape(req.body.messageSenderId)};`, (err, result) => { 
            if (err) {
                throw err;
                return res.status(400).send({
                    message: err,
                });
            }
            console.log('Second Result: ' + JSON.stringify(result));
            messageSenderUserName = result[0]['username'];
            const message = req.body.message;

            db.query(`INSERT INTO message (id, messageSenderId, messageReceiverId, message, messageTime, messageNotificationEventName, isDelivered, messageSenderUsername, messageReceiverUserName) VALUES (
                '${uuid.v4()}',
            '${req.body.messageSenderId}', 
            '${req.body.messageReceiverId}', 
            '${req.body.message}', now(), 'example', 0, ${JSON.stringify(messageSenderUserName)}, ${JSON.stringify(messageReceiverUserName)});`, 
            (err, result) => {
                if (err) {
                    return res.status(500).send({
                        message: err,
                    });
                } 
                
                db.query(`SELECT * FROM message WHERE messageSenderId=${db.escape(req.body.messageSenderId)} 
                    and messageReceiverId=${db.escape(req.body.messageReceiverId)}
                    or messageSenderId=${db.escape(req.body.messageReceiverId)} 
                    and messageReceiverId=${db.escape(req.body.messageSenderId)} ORDER BY messageTime ASC;`, (err, result) => { 
                        if (err) {
                            throw err;
                            return res.status(400).send({
                                message: err,
                            });
                        }   

                        const registrationTokens = [
                            device1Token,
                            device2Token,
                          ];
                        const notificationMessage = { 
                            notification: {
                                title: 'New Message',
                                body: message,
                            },
                            tokens: registrationTokens
                        };
                        sendPushNotification(req, res, notificationMessage);
                    });
            });
        });
    });
});

module.exports = messageRouter;