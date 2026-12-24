const express = require('express')
const app = express()

app.route("/", (req, res) => res.send("Hello"));

app.listen(3000, () => console.log("Listening"))