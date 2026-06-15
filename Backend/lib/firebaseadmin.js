var firebase = require("firebase-admin");
var path = require("path");

var serviceAccountPath = process.env.GOOGLE_APPLICATION_CREDENTIALS || path.join(__dirname, "serviceAccountKey.json");
var serviceAccount = require(serviceAccountPath);

const firebaseToken = 'fE-DRzwwS86Cw_W844nAUm:APA91bHZNnmvHx2SbKzMKf78jbhKBjK8Zzjp19FsvSvoEq98H_gpoj46oVMA_HaDobXSsSB2LT8XPE1Fk-36ctNoFgLLeKLymwGjntQcG0YWzHZtAfLQJPpEjEMKLkJLyZZMnLDKvYz8';

firebase.initializeApp({
  credential: firebase.credential.cert(serviceAccount)
});

const payload = {
    notification: { 
        title: "Test",
        body: "Test Body",
        click_action: 'FLUTTER_NOTIFICATION_CLICK'
    },
    data: {
        data1: 'data1 value',
        data2: 'data2 value',
    }
}

const options = { priority: 'high', timeToLive: 60*60*24, };

firebase.messaging().sendToDevice(firebaseToken, payload, options);

module.exports.firebase = firebase
