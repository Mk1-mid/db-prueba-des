const express = require('express');
const connectMongo = require('./db/mongo');
require('dotenv').config();

const app = express();
app.use(express.json());

connectMongo();
app.listen(process.env.PORT || 3000);
