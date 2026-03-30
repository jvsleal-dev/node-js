const Sequelize = require("sequelize");
//conexão ao BD
//nome,usuario,senha
const sequelize = new Sequelize("bd01", "root", "Iranildo2021@", {
  //rodando no proprio pc
  host: "localhost",
  //tipo de bd
  dialect: "mysql",
});
//postagens
//define uma tabela
const Postagem = sequelize.define("postagens", {
  titulo: {
    type: Sequelize.STRING,
    //string tem limite de tamanho
  },
  conteudo: {
    type: Sequelize.TEXT,
    //texto não tem limite
  },
});
/*
Postagem.create({
    titulo:"um titulo 01",
    conteudo:"voebmdibdjgbd"
});
*/
//Postagem.sync({ force: true });

const Usuario = sequelize.define("usuarios", {
  nome: {
    type: Sequelize.STRING,
  },
  sobrenome: {
    type: Sequelize.STRING,
  },
  idade: {
    type: Sequelize.INTEGER,
  },
  email: {
    type: Sequelize.STRING,
  },
});
Usuario.create({
    nome:'vitor',
    sobrenome:'leal',
    idade:18,
    email:'vitor@gmail.com'
})
//sincroniza a tabela com o mysql
//Usuario.sync({force:true})







//verificar se foi conectado
/*
sequelize.authenticate().then(function(){
    //then é execultado após uma ação
    console.log("conectado com sucesso")
}).catch(function(erro){
    console.log('falha ao se conectar' + erro)
})
*/
