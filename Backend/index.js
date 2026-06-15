const express = require('express');

const app = express()

const cors = require('cors');

const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use('/uploads', express.static('uploads'));

const authenticationRouter = require('./routes/authenticationRouter.js');
const userRouter = require('./routes/userRouter.js');
const doctorRouter = require('./routes/doctorRouter.js');
const patientRouter = require('./routes/patientRouter.js');
const departmentRouter = require('./routes/departmentRouter.js');
const messageRouter = require('./routes/messageRouter.js');

app.use('/api/auth', authenticationRouter);
app.use('/api/user', userRouter);
app.use('/api/doctor', doctorRouter);
app.use('/api/patient', patientRouter);
app.use('/api/department', departmentRouter);
app.use('/api/message', messageRouter);

app.listen(PORT, () => console.log("Server running on port: " + PORT));