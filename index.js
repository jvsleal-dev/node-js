var express = require("express");

const app = express();
const { engine } = require("express-handlebars");
const Sequelize = require("sequelize");
//conexão com o BD
const sequelize = new Sequelize("bd01", "root", "Iranildo2021@", {
  host: "localhost",
  dialect: "mysql",
});


//config
//template engine
app.engine("handlebars", engine({ defaultLayout: "main" }));
app.set("view engine", "handlebars");
//main taplate padrão do projeto
//rotas
app.get("/", (req, res) => {
  res.send("Servidor OK");
});
app.get('/cadastro',function(req,res){
  res.render('formulario')
})

app.listen(8081, function () {
  console.log("servido rodando");
});
