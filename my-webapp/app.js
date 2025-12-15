const express = require("express");
const app = express();
const port = process.env.PORT || 3000;

app.get("/", (req, res) => {
  res.send("Hello! Welcome to my dynamic Node.js Web Application deployed on ECS Fargate!");
});

app.get("/data", (req, res) => {
  res.json({
    message: "Dynamic JSON response",
    time: new Date().toISOString(),
  });
});

app.listen(3000,  "0.0.0.0", () => {
  console.log("Server running on 0.0.0.0:3000");
});
