CREATE TABLE usuarios(
 id int(5) AUTO_INCREMENT,
 nome VARCHAR(50),
 email VARCHAR(100),
 idade INT,
 primary key(id)
);

insert into usuarios(nome,email,idade) values ('vitor','vitor@gmail.com',18);
select * from usuarios;
show tables;
select * from usuarios where idade >= 18;
select * from usuarios where  nome = 'vitor';
delete from usuarios where idade = 16;
update usuarios set nome = "vitor leal" where id = 2;
