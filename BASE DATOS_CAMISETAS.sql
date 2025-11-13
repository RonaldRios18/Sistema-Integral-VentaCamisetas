create database proyecto_sist_gestion;
use proyecto_sist_gestion;


-- CREACIÓN DE LA TABLA EMPLEADO
CREATE TABLE EMPLEADO (
    codEmple INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(30) NOT NULL,
    apellido VARCHAR(30) NOT NULL,
    cargo VARCHAR(30) NOT NULL,
    genero VARCHAR(50) NOT NULL,
    departamento VARCHAR(30) NOT NULL,
    fechaIngreso DATE NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY(codEmple)
);

-- PROCEDIMIENTO DE REGISTRAR EMPLEADO
CREATE PROCEDURE SP_REGISTRAR_EMPLEADO(
  in codigoEmple int,
  IN nombre VARCHAR(30),
    IN apellido VARCHAR(30),
    IN cargo VARCHAR(30),
    IN genero VARCHAR(50),
    IN departamento VARCHAR(30),
    IN fechaIngreso DATE,
    IN salario DECIMAL(10,2)
)
    INSERT INTO EMPLEADO values(codEmple,nombre, apellido, cargo, genero, departamento, fechaIngreso, salario);
call sp_registrar_empleado(1,'Angel','Ugarte','gerente','m','lima','2000-10-10','20000.00');

select * from empleado;
-- PROCEDIMIENTO DE ACTUALIZAR EMPLEADO
create PROCEDURE SP_ACTUALIZAR_EMPLEADO(
    IN codEmpleE INT,
    IN nombreE VARCHAR(30),
    IN apellidoE VARCHAR(30),
    IN cargoE VARCHAR(30),
    IN generoE VARCHAR(50),
    IN departamentoE VARCHAR(30),
    IN fechaIngresoE DATE,
    IN salarioE DECIMAL(10,2)
)
    UPDATE EMPLEADO 
    SET 
        nombre = nombreE,
        apellido = apellidoE,
        cargo = cargoE,
        genero = generoE,
        departamento = departamentoE,
        fechaIngreso = fechaIngresoE,
        salario = salario
    WHERE EMPLEADO.codEmple = codEmpleE;
call sp_actualizar_empleado(1,'Rogel','Almada','gerente','m','lima','2000-10-10','20000.00');



-- PROCEDIMIENTO DE ELIMINAR EMPLEADO
create PROCEDURE SP_ELIMINAR_EMPLEADO(
    IN codEmpleE INT
)
    DELETE FROM EMPLEADO WHERE codEmple = codEmpleE;

-- PROCEDIMIENTO DE LISTAR EMPLEADOS
CREATE PROCEDURE SP_LISTAR_EMPLEADOS()
    SELECT * FROM EMPLEADO;

-- PROCEDIMIENTO DE BUSCAR EMPLEADO POR CÓDIGO
CREATE PROCEDURE SP_BUSCAR_EMPLEADO_POR_CODIGO(
    IN codEmple INT
)
    SELECT * FROM EMPLEADO WHERE EMPLEADO.codEmple = codEmple;

-- Llamadas a los procedimientos

-- Llamada para registrar empleados
CALL SP_REGISTRAR_EMPLEADO(1,'Juan', 'Perez Rueda', 'Vendedor', 'M', 'Lima', '2024-02-08', 1500.00);
CALL SP_REGISTRAR_EMPLEADO(2,'Carlos', 'Rodriguez Flores', 'Vendedor', 'M', 'Lima', '2024-05-08', 2500.00);
CALL SP_REGISTRAR_EMPLEADO(3,'Ana María', 'Sánchez', 'Vendedor', 'F', 'Arequipa', '2024-06-15', 5000.00);
CALL SP_REGISTRAR_EMPLEADO(4,'Luis Alberto', 'Gutiérrez', 'Jefe de Ventas', 'M', 'Trujillo', '2024-07-22', 3500.00);

-- Llamada para listar empleados
CALL SP_LISTAR_EMPLEADOS();

-- Llamada para actualizar empleado 
CALL SP_ACTUALIZAR_EMPLEADO(1, 'Juan', 'Perez Rueda', 'Vendedor', 'M', 'Lima', '2024-03-01', 1600.00);

-- Llamada para eliminar empleado 
 CALL SP_ELIMINAR_EMPLEADO(1);

-- Llamada para buscar empleado por código 
CALL SP_BUSCAR_EMPLEADO_POR_CODIGO(2);

SELECT * FROM EMPLEADO;
/--aa-------------------------------------------------------------------aa--/

create table CLIENTE(
codClie int not null auto_increment,
dni char (8) not null,
apellido varchar(30) not null,
nombre varchar(30) not null,
correo varchar(40) not null,
ncelular char(9) not null,
sexo varchar(15) not null,
primary key(codClie)
);

SELECT * FROM CLIENTE;

/PROCEDIMIENTO DE REGISTRAR EMPLEADO/
CREATE PROCEDURE SP_REGISTRAR_CLIENTE(
in codClie int ,
 in  dni char (8) ,
in apellido varchar(30) ,
in nombre varchar(30) ,
in correo varchar(40) ,
 in   ncelular char(9) ,
  in   sexo varchar(15)

)

INSERT INTO CLIENTE VALUES (codClie,dni,apellido,nombre,correo,ncelular,sexo);


CALL SP_REGISTRAR_CLIENTE(1,'48569658','Perez Rueda','Angel Saul','angel@gmail.com','986956326','Masculino');
CALL SP_REGISTRAR_CLIENTE(2,'25698785','Hidalgo Gonzales','Frank Raul','raul@gmail.com','968589696','Masculino');
CALL SP_REGISTRAR_CLIENTE(3,'26585696','Mayta Flores','Anais Thalia','anais@gmail.com','982586326','Femenino');
CALL SP_REGISTRAR_CLIENTE(4,'45896878','Teran Vera','Andre Jorge','angel@gmail.com','986956326','Masculino');
CALL SP_REGISTRAR_CLIENTE(5,'25869789','Salvador Sanchez','Isabel Sophia','isabel@gmail.com','986525896','Femenino');
CALL SP_REGISTRAR_CLIENTE(6,'12589878','Garcia Vasquez','Roger Enrique','angel@gmail.com','986578485','Masculino');


SELECT * FROM CLIENTE;


/PROCEDIMIENTO DE ACTUALIZAR EMPLEADO/

create PROCEDURE SP_ACTUALIZAR_CLIENTE(
in codClien int ,
 in  dni char (8) ,
in apellido varchar(30) ,
in nombre varchar(30) ,
in correo varchar(40) ,
 in   ncelular char(9) ,
  in   sexo varchar(15)
)
UPDATE CLIENTE
SET 
dni=dni,
    apellido = apellido,
    nombre = nombre,
    correo = correo,
    ncelular = ncelular,
    sexo = sexo
    
WHERE CLIENTE.codClie = codClien;

CALL SP_ACTUALIZAR_CLIENTE(1,'48695636','Perez ','Roel', 'Roel@gmail.com', '986596589', 'M');

SELECT * FROM CLIENTE;

/PROCEDIMIENTO DE EMLIMINAR EMPLEADO/
drop PROCEDURE SP_ELIMINAR_CLIENTE;

CREATE PROCEDURE SP_ELIMINAR_CLIENTE(
    IN codCliente INT
)
DELETE FROM CLIENTE WHERE codClie = codCliente;

CALL SP_ELIMINAR_CLIENTE(1);

/PROCEDIMIENTO DE LISTar cliente/

CREATE PROCEDURE SP_LISTAR_CLIENTE()
SELECT * FROM CLIENTE;

CALL SP_LISTAR_CLIENTE();

/PROCEDIMIENTO ALMACENADO PARA BUSCAR UN CLIENTE POR CODIGO/

CREATE PROCEDURE SP_BUSCAR_CLIENTE_POR_CODIGO(
    IN codClie INT
)
SELECT * FROM CLIENTE WHERE CLIENTE.codClie = codClie;


CALL SP_BUSCAR_CLIENTE_POR_CODIGO(1);


/--aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa--/



create table  PRODUCTO(
id_P int  not null AUTO_INCREMENT,
descripción	varchar(100) not null,
precio	DECIMAL(10,2) not null,
categoría	VARCHAR(15) not null,
seccion varchar (30) not null,
stockTallaM int not null,
urlImagen	VARCHAR(1000) not null,
primary key(id_P)
);




/PROCEDIMIENTO DE REGISTRAR EMPLEADO/
create PROCEDURE SP_REGISTRAR_PRODUCTO(
in codPro int ,
in descrip	varchar(100) ,
in precioP	DECIMAL(10,2)  ,
in cate	VARCHAR(15)  ,
in seccion varchar (30),
in stockTallaM int ,
in urlIma	VARCHAR(1000) 

)

INSERT INTO PRODUCTO VALUES (codPro,descrip,precioP,cate,seccion,stockTallaM,urlIma);

select * from PRODUCTO;










	CALL SP_REGISTRAR_PRODUCTO(1, 'Andre Carrillo - Perú 2018', '199.99', 'PAIS', 'SUDAMERICA', 4, 'https://confeccionesmafer.pe/wp-content/uploads/2018/08/camiseta-peru.jpg');
    CALL SP_REGISTRAR_PRODUCTO(2, 'Paolo Guerrero - Perú 2019', '199.99', 'PAIS', 'SUDAMERICA', 3, 'https://www.surferpunkerskater.com/wp-content/uploads/2020/09/PE01-2019-Copa-America-Sub-Capeon-Frente.jpg');
    CALL SP_REGISTRAR_PRODUCTO(3, 'Teofilo Cubillas - Perú 1970', '79.99', 'PAIS', 'SUDAMERICA', 2, 'https://www.vintagefootballclub.com/wp-content/uploads/2018/07/peru-1970-1-700x700.jpg');
    CALL SP_REGISTRAR_PRODUCTO(4, 'Juan Oblitas - Perú 1985', '79.99', 'PAIS', 'SUDAMERICA', 2, 'https://peruonline.store/wp-content/uploads/2021/09/IMG_4152-scaled.jpg');
    CALL SP_REGISTRAR_PRODUCTO(5, 'Ronaldinho - Brasil 2006', '89.99', 'PAIS', 'SUDAMERICA', 4, 'http://mlb-d2-p.mlstatic.com/camisa-seleco-brasil-nike-copa-2006-nova-autentica-124001-MLB20264499430_032015-F.jpg?square=false');
    CALL SP_REGISTRAR_PRODUCTO(6, 'Ronaldo - Brasil 2002', '89.99', 'PAIS', 'SUDAMERICA', 4, 'https://static.wixstatic.com/media/850697_7af1ccaf8c5f4a4fac10a42fa6284e2c~mv2.jpg/v1/fill/w_526,h_526,al_c,q_80,enc_auto/850697_7af1ccaf8c5f4a4fac10a42fa6284e2c~mv2.jpg');
    CALL SP_REGISTRAR_PRODUCTO(7, 'Pelé - Brasil 1970', '79.99', 'PAIS', 'SUDAMERICA', 3, 'https://i.pinimg.com/originals/d1/8f/29/d18f293fa8b87670ad64aab327a60ada.jpg');
    CALL SP_REGISTRAR_PRODUCTO(8, 'Romario - Brasil 1994', '79.99', 'PAIS', 'SUDAMERICA', 2, 'https://images.tcdn.com.br/img/img_prod/1050340/selecao_brasileira_1994_1669_1_f6c1d6dc8b27c6ff7bde008126604f85.jpg');
   CALL SP_REGISTRAR_PRODUCTO (9, 'Messi - Argentina 2022', '79.99', 'PAIS', 'SUDAMERICA', 5, 'https://cdn11.bigcommerce.com/s-3stx4pub31/images/stencil/1280w/products/6646/19339/camiseta-titular-oficial-messi-seleccion-argentina-shirt-1__89868.1663244305.jpg?c=2');
    CALL SP_REGISTRAR_PRODUCTO(10, 'Agüero - Argentina 2014', '79.99', 'PAIS', 'SUDAMERICA', 8, 'https://1.bp.blogspot.com/-LYP5buoY5pQ/UqFRuNLWk4I/AAAAAAAAQ_A/tVIlKr6C0cM/s1600/camiseta+oficial+2014+selecci%C3%B3n+argentina+futbol+adidas+mundial.jpg');
   CALL SP_REGISTRAR_PRODUCTO (11, 'Riquelme - Argentina 2006', '89.99', 'PAIS', 'SUDAMERICA', 5, 'http://legendarixs.com/cdn/shop/files/67113373.jpg?v=1691690985');
    CALL SP_REGISTRAR_PRODUCTO(12, 'Maradona - Argentina 1986', '89.99', 'PAIS', 'SUDAMERICA', 7, 'http://cdn.shopify.com/s/files/1/0567/2907/5873/products/WhatsAppImage2021-05-13at14.07.48.jpg?v=1620926363');
   CALL SP_REGISTRAR_PRODUCTO (13, 'Suarez - Uruguay 2014', '69.99', 'PAIS', 'SUDAMERICA', 8, 'https://www.footballshirtculture.com/images/old/uruguay-world-cup-2014-puma-home-football-shirt.jpeg');
    CALL SP_REGISTRAR_PRODUCTO(14, 'Forlan - Uruguay 2010', '69.99', 'PAIS', 'SUDAMERICA', 6, 'https://tse4.mm.bing.net/th?id=OIP.LTYCABowk0E8bC3vtzvd1wHaGV&pid=Api&P=0&h=180');
    CALL SP_REGISTRAR_PRODUCTO(15, 'James Rodriguez - Colombia 2014', '79.99', 'PAIS', 'SUDAMERICA', 8, 'https://tse3.mm.bing.net/th?id=OIP.mBATxd9cZFBQyH7js5TARAHaIc&pid=Api&P=0&h=180');
   CALL SP_REGISTRAR_PRODUCTO (16, 'Valderrama - Colombia 1990', '79.99', 'PAIS', 'SUDAMERICA', 5, 'https://tse1.mm.bing.net/th?id=OIP.N1Y_6AUnyuPmYtnGB0F6mQHaHa&pid=Api&P=0&h=180');


 CALL SP_REGISTRAR_PRODUCTO(17, 'Platiní - Francia 1982', '79.99', 'PAIS', 'EUROPA', 5, 'https://tse4.mm.bing.net/th?id=OIP.dinv1NeheiaZWN-idFc9sQHaHa&pid=Api&P=0&h=180');
    CALL SP_REGISTRAR_PRODUCTO(18, 'Zidane - Francia 1998', '79.99', 'PAIS', 'EUROPA', 7, 'https://i.etsystatic.com/26116247/r/il/bddfab/3013674342/il_1588xN.3013674342_64jc.jpg');
    CALL SP_REGISTRAR_PRODUCTO(19, 'Zidane - Francia 2006', '89.99', 'PAIS', 'EUROPA', 8, 'https://tiendagolperu.com/wp-content/uploads/2023/02/10francia.jpeg');
   CALL SP_REGISTRAR_PRODUCTO (20, 'Mbappe - Francia 2018', '79.99', 'PAIS', 'EUROPA', 5, 'https://www.futbolemotion.com/imagesarticulos/121096/grandes/camiseta-nike-francia-vapor-primera-equipacion-2017-2018-nino-obsidian-white-0.jpg');
    CALL SP_REGISTRAR_PRODUCTO(21, 'Cristiano Ronaldo - Portugal 2018', '79.99', 'PAIS', 'EUROPA', 7, 'https://tse2.mm.bing.net/th?id=OIP.uIJ_le6IZ5cii8YXNI1BOQHaJx&pid=Api&P=0&h=180');
   CALL SP_REGISTRAR_PRODUCTO (22, 'Cristiano Ronaldo - Portugal 2016', '69.99', 'PAIS', 'EUROPA', 8, 'http://thevault.co.uk/cdn/shop/products/Portugal-Euro-Final-2016-Shirt-208528.jpg?v=1699373423');
   CALL SP_REGISTRAR_PRODUCTO (23, 'Figo - Portugal 2006', '69.99', 'PAIS', 'EUROPA', 5, 'https://assets-es.imgfoot.com/media/cache/800x800/portugal-home-2006.jpg');
   CALL SP_REGISTRAR_PRODUCTO (24, 'Eusebio - Portugal 1966', '79.99', 'PAIS', 'EUROPA', 7, 'https://tse1.mm.bing.net/th?id=OIP.4TvIgnj8dMqM4j764yE-VQHaHa&pid=Api&P=0&h=180');
   CALL SP_REGISTRAR_PRODUCTO (25, 'Xavi Hernandez - España 2008', '79.99', 'PAIS', 'EUROPA', 6, 'https://tiendayofutbol.es/5123-home_default/camiseta-espana.jpg');
   CALL SP_REGISTRAR_PRODUCTO (26, 'Iniesta - España 2010', '69.99', 'PAIS', 'EUROPA', 8, 'https://tse1.mm.bing.net/th?id=OIP.IMf5WhApTyMt2-E2AdpgjAHaHa&pid=Api&P=0&h=180');
   CALL SP_REGISTRAR_PRODUCTO (27, 'Roberto Baggio - Italia 1990', '79.99', 'PAIS', 'EUROPA', 6, 'https://http2.mlstatic.com/D_NQ_NP_752512-MLA52927000815_122022-W.jpg');
   CALL SP_REGISTRAR_PRODUCTO (28, 'Totti - Italia 2006', '79.99', 'PAIS', 'EUROPA', 4, 'https://tse2.mm.bing.net/th?id=OIP.PZb1UffhjrpXOoPC2F8PWwHaHa&pid=Api&P=0&h=180');
  CALL SP_REGISTRAR_PRODUCTO  (29, 'Thomas Muller - Alemania 2014', '69.99', 'PAIS', 'EUROPA', 7, 'http://www.lapelotona.com/wp-content/uploads/2013/11/Camiseta-Alemania-adidas-copa-Mundial-Brasil-2014.jpg');
   CALL SP_REGISTRAR_PRODUCTO (30, 'Beckenbauer - Alemania 1974', '79.99', 'PAIS', 'EUROPA', 5, 'https://i.pinimg.com/originals/55/43/81/554381a50705b1da75fa5276c080bc99.jpg');
    CALL SP_REGISTRAR_PRODUCTO(31, 'Robben - Holanda 2010', '79.99', 'PAIS', 'EUROPA', 7, 'https://2.bp.blogspot.com/-6fF8aKpTccw/TbYTPwZpsUI/AAAAAAAABYw/qjpkECTzyNQ/s1600/HOLANDA+1.png');
    CALL SP_REGISTRAR_PRODUCTO(32, 'Cruyff - Holanda 1974', '69.99', 'PAIS', 'EUROPA', 8, 'https://d2r9epyceweg5n.cloudfront.net/stores/002/378/001/products/holanda1974render-copia1-0f6ea786c9899f432816641636029681-640-0.jpg');




CALL SP_REGISTRAR_PRODUCTO(33, 'Suarez - Liverpool 2014', '79.99', 'CLUB', 'LIGA_INGLESA',  4,'https://classic-shirts.com/eng_pl_2013-14-LIVERPOOL-SHIRT-XL-231969_1.jpg');
  CALL SP_REGISTRAR_PRODUCTO  (34, 'Gerard - Liverpool 2005', '79.99', 'CLUB', 'LIGA_INGLESA', 7, 'https://images.tcdn.com.br/img/img_prod/638286/camisa_liverpool_retro_2005_uniforme_titular_reebok_5393_1_5d620c2a09e9c52d49bc22f43f67a017.jpg');
 CALL SP_REGISTRAR_PRODUCTO   (35, 'Drogba - Chelsea 2009', '79.99', 'CLUB', 'LIGA_INGLESA', 6,'https://tse2.mm.bing.net/th?id=OIP.iY8GJQwUEPhTojCydSZIsAHaHJ&pid=Api&P=0&h=180');
  CALL SP_REGISTRAR_PRODUCTO  (36, 'John Terry - Chelsea 2011', '79.99', 'CLUB', 'LIGA_INGLESA', 7,'https://tse2.mm.bing.net/th?id=OIP.yxO5DMANih_Lk_kzZ8pGMQAAAA&pid=Api&P=0&h=180');
  CALL SP_REGISTRAR_PRODUCTO  (37, 'Cristiano Ronaldo - Manchester United 2008', '69.99', 'CLUB', 'LIGA_INGLESA',  5,  'https://tse3.mm.bing.net/th?id=OIP.uGJ-m19_lCydwRY3ZKbVBwHaHa&pid=Api&P=0&h=180');
  CALL SP_REGISTRAR_PRODUCTO  (38, 'Beckham - Manchester United 1998', '69.99', 'CLUB', 'LIGA_INGLESA',  4, 'https://tse4.mm.bing.net/th?id=OIP.80sCqy297GVFlw-EbFKdugHaHa&pid=Api&P=0&h=180');
 CALL SP_REGISTRAR_PRODUCTO   (39, 'Henry - Arsenal 2003', '79.99', 'CLUB', 'LIGA_INGLESA', 7, 'https://tse1.mm.bing.net/th?id=OIP.d5vk9ouTeYYhwN7NF48VeQHaHa&pid=Api&P=0&h=180');
  CALL SP_REGISTRAR_PRODUCTO  (40, 'Bergkamp - Arsenal 2005', '79.99', 'CLUB', 'LIGA_INGLESA',  6,  'https://tse4.mm.bing.net/th?id=OIP.F3Mzg15SN8nBEH9Kd3kDGwHaF5&pid=Api&P=0&h=180');














CALL SP_REGISTRAR_PRODUCTO(41,'Kaká - Milan 2006','69.99','CLUB','LIGA_ITALIA','8','https://premierretros.co.uk/wp-content/uploads/2022/03/0206065C-4525-44C9-9C20-CA94C12D14A0-scaled.jpeg');
CALL SP_REGISTRAR_PRODUCTO(42,'Shevchenko - Milan 2002','69.99','CLUB','LIGA_ITALIA','4','https://footix.it/278-tm_thickbox_default/maglia-home-milan-2002-03.jpg');
CALL SP_REGISTRAR_PRODUCTO(43,'Pirlo - Juventus 2012','69.99','CLUB','LIGA_ITALIA','3','https://www.thesoccerstore.com/media/catalog/product/cache/276475ec3ca32366d643b8dc06b4c45e/-/4/-479331_106_a.jpg');
CALL SP_REGISTRAR_PRODUCTO(44,'Del Piero - Juventus 1995','79.99','CLUB','LIGA_ITALIA','6','https://tse4.mm.bing.net/th?id=OIP.FFdMFdHtEpNkaR2or18osAAAAA&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(45,'Diego Milito - Inter de Milan 2010','79.99','CLUB','LIGA_ITALIA','7','https://i.etsystatic.com/23791755/r/il/e3b14a/2564410301/il_1588xN.2564410301_bt4k.jpg');
CALL SP_REGISTRAR_PRODUCTO(46,'Mathaus - Inter de Milan 1990','69.99','CLUB','LIGA_ITALIA','8','https://i.pinimg.com/originals/0b/46/e5/0b46e58b7a7ea9761328cbf975a91c34.jpg');
CALL SP_REGISTRAR_PRODUCTO(47,'Totti - Roma 2000','69.99','CLUB','LIGA_ITALIA','6','https://camisetasfutbolmania.com/11843-large_default/camiseta-roma-retro-clasica-primera-equipacion-2000-2001.jpg');
CALL SP_REGISTRAR_PRODUCTO(48,'Vargas - Fiorentina 2009','79.99','CLUB','LIGA_ITALIA','5','https://www.oldfootballshirts.com/img/shirts/360/extra_football_shirt_14044_1.jpg');



CALL SP_REGISTRAR_PRODUCTO(49,'Neymar - Barcelona 2015','79.99','CLUB','LIGA_ESPAÑA','8','http://4.bp.blogspot.com/-8D-zPVjvBS0/U3vWAt_M7vI/AAAAAAAAQUs/kyKdwLjBCsg/s1600/FC+Barcelona+14-15+Home+Kit+(1).jpg');
CALL SP_REGISTRAR_PRODUCTO(50,'David Villa - Barcelona 2011','79.99','CLUB','LIGA_ESPAÑA','7','https://tse2.mm.bing.net/th?id=OIP.pYewnVg9jfPELdxsS8OsZwHaHa&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(51,'Messi - Barcelona 2009','69.99','CLUB','LIGA_ESPAÑA','8','https://tse1.mm.bing.net/th?id=OIP.KxIle-nFk0fuYFP6DDhgYAAAAA&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(52,'Ronaldinho - Barcelona 2005','79.99','CLUB','LIGA_ESPAÑA','5','https://tse1.mm.bing.net/th?id=OIP.v9DF9X6CFqTdhkabYE8gcQHaF4&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(53,'Ronaldo - Real Madrid 2018','69.99','CLUB','LIGA_ESPAÑA','6','https://tse4.mm.bing.net/th?id=OIP.3CJR9WviocrqmDSwT02VigHaHa&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(54,'Ronaldo - Real Madrid 2017','69.99','CLUB','LIGA_ESPAÑA','8','https://4.bp.blogspot.com/-nlq0gXo98wI/V4d1t2hRAVI/AAAAAAAA8qs/xaOoLI-GsfknKNROp-bzR5jPeIUUkxLdQCLcB/s1600/real-madrid-16-17-away-kit-4.jpg');
CALL SP_REGISTRAR_PRODUCTO(55,'Ronaldo - Real Madrid 2013','79.99','CLUB','LIGA_ESPAÑA','9','https://images.mantosdofutebol.com.br/wp-content/uploads/2012/12/real-madrid-2013-titular-adidas.jpg');
CALL SP_REGISTRAR_PRODUCTO(56,'Falcao - Atlético Madrid 2012','69.99','CLUB','LIGA_ESPAÑA','5','https://tse2.mm.bing.net/th?id=OIP.UHD2EIQyvZeeNU6DjMIPQAHaGu&pid=Api&P=0&h=180');



CALL SP_REGISTRAR_PRODUCTO(57,'Lewandowski - Bayer Munich 2019','79.99','CLUB','LIGA_ALEMANIA','7','https://tse4.mm.bing.net/th?id=OIP.grujzRcQob_liNawEmbhUAHaHa&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(58,'Ribery - Bayer Munich 2013','89.99','CLUB','LIGA_ALEMANIA','3','https://tse2.mm.bing.net/th?id=OIP.hgUe3k3rtwY787PxK3h24gAAAA&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(59,'Reus - Borussia Dormunt 2012','79.99','CLUB','LIGA_ALEMANIA','6','https://tse2.mm.bing.net/th?id=OIP.iLUoNSeH89pkrB8l4gFlngHaKd&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(60,'Dembele - Borussia Dormunt 2016','69.99','CLUB','LIGA_ALEMANIA','7','https://tse2.mm.bing.net/th?id=OIP.YUMYLvEddjtVeiIAo0BQXQHaJF&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(61,'Farfán - Schalke 04 2008','69.99','CLUB','LIGA_ALEMANIA','4','https://classic-shirts.com/eng_pl_2008-10-FC-SCHALKE-04-FARFAN-SHIRT-XXL-282004_1.jpg');
CALL SP_REGISTRAR_PRODUCTO(62,'Pizarro - Werder Bremer 1999','79.99','CLUB','LIGA_ALEMANIA','7','https://tse2.mm.bing.net/th?id=OIP.BD8lN1NRHXe6ytBusqRDHgHaFs&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(63,'Arturo Vidal - Bayer Leverkusen 2011','79.99','CLUB','LIGA_ALEMANIA','8','https://tse3.mm.bing.net/th?id=OIP.RX7D0Dt7u5B99jHNVLV_sQHaJ8&pid=Api&P=0&h=180');




CALL SP_REGISTRAR_PRODUCTO(64,'Everton - Flamengo 2019','69.99','CLUB','LIGA_BRASIL','5','https://static3.tcdn.com.br/img/img_prod/398440/adidas_flamengo_home_2019_libertadores_jersey_60959_3_20211018181831.jpg');
CALL SP_REGISTRAR_PRODUCTO(65,'Guerrero - Flamengo 2016','69.99','CLUB','LIGA_BRASIL','4','http://todosobrecamisetas.com/wp-content/uploads/Flamengo-Camisa-2016-1000x1000.jpg');
CALL SP_REGISTRAR_PRODUCTO(66,'Rony - Palmeiras 2020','79.99','CLUB','LIGA_BRASIL','7','https://http2.mlstatic.com/D_NQ_NP_889232-MLB43250598491_082020-F.jpg');
CALL SP_REGISTRAR_PRODUCTO(67,'Ricardinho - Palmeiras 2003','79.99','CLUB','LIGA_BRASIL','6','https://4.bp.blogspot.com/-ekAdEGT67bo/ULVMYRS7bBI/AAAAAAAACDM/NO5rSC-9__U/s1600/Palmeiras+2003.png');
CALL SP_REGISTRAR_PRODUCTO(68,'Pele - Santos FC 1962','69.99','CLUB','LIGA_BRASIL','5','https://images.tcdn.com.br/img/img_prod/657285/camisa_santos_1962_retro_mundial_masculina_653_1_20220408102737.jpg');
CALL SP_REGISTRAR_PRODUCTO(69,'Neymar - Santos FC 2012','79.99','CLUB','LIGA_BRASIL','4','https://1.bp.blogspot.com/-J-aOkoWPs7s/Te0ywIolzuI/AAAAAAAABMg/gKOOow4geIY/s1600/santosfc1.jpg');
CALL SP_REGISTRAR_PRODUCTO(70,'Guerrero - Corinthians 2012','79.99','CLUB','LIGA_BRASIL','7','https://tse3.mm.bing.net/th?id=OIP.hrWw_CAewmd7BaPv0p2njQHaIu&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(71,'Adriano - Internacional FC 2006','69.99','CLUB','LIGA_BRASIL','4','https://tse1.mm.bing.net/th?id=OIP.rei7AjSrJJ6s15414aPM6AAAAA&pid=Api&P=0&h=180');




CALL SP_REGISTRAR_PRODUCTO(72,'Pinola - River Plate 2018','69.99','CLUB','LIGA_ARGENTINA','7','https://tiendariver.vteximg.com.br/arquivos/ids/161218-1000-1000/ADCF8965_1.jpg?v=636893933450330000');
CALL SP_REGISTRAR_PRODUCTO(73,'Crespo - River Plate 1996','79.99','CLUB','LIGA_ARGENTINA','8','https://trizop.com/wp-content/uploads/2022/05/65ef2eaf-scaled.jpg');
CALL SP_REGISTRAR_PRODUCTO(74,'Riquelme - Boca Juniors 2003','79.99','CLUB','LIGA_ARGENTINA','5','https://www.camisetasdefutbolshop.com/image/cache/20230517SX/camiseta-boca-junior-2003-04-1-equipacion-retro-001-1000x1000.jpg');
CALL SP_REGISTRAR_PRODUCTO(75,'Palermo - Boca Juniors 2000','79.99','CLUB','LIGA_ARGENTINA','4','https://tse3.mm.bing.net/th?id=OIP.wajgQv7LgtIQFct31GHdRgHaMU&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(76,'Milito - Racing FC 2001','69.99','CLUB','LIGA_ARGENTINA','7','https://todosobrecamisetas.com/wp-content/uploads/camiseta-kappa-racing-campeon-2001-4.jpg');
CALL SP_REGISTRAR_PRODUCTO(77,'Bilardo - Independiente FC 1984','89.99','CLUB','LIGA_ARGENTINA','5','https://tse1.mm.bing.net/th?id=OIP.EAbWEouO_pXmXfzHQo7tSwHaJs&pid=Api&P=0&h=180');
CALL SP_REGISTRAR_PRODUCTO(78,'Hector Veira - Talleres 1980','89.99','CLUB','LIGA_ARGENTINA','7','https://lecoqsportif.com.ar/wp-content/uploads/2024/01/Camiseta-Talleres-4.jpg');
CALL SP_REGISTRAR_PRODUCTO(79,'Maradona - Argentinos Juniors 1985','89.99','CLUB','LIGA_ARGENTINA','8','https://i.ebayimg.com/images/g/hNoAAOSwHclj0UFs/s-l1600.png');





CALL SP_REGISTRAR_PRODUCTO(1,'CAMISETA ARGENTINA 2022','S','45.99','CLUB','10','https://library.sportingnews.com/styles/crop_style_16_9_mobile_2x/s3/2022-08/-62ae8877-061b-4ce9-a544-d7cc41bb427a.png?itok=pvmUfzrf');


SELECT * FROM PRODUCTO;

/listar selecciones/
/PROCEDIMIENTO PARA LISTADO POR SECCIONES/


create PROCEDURE PRODUCTOS_SELECCIONES()
SELECT *
FROM PRODUCTO
WHERE categoría = 'PAIS' AND seccion = 'SUDAMERICA';


call PRODUCTOS_SELECCIONES();
/Listar paises europeos/

CREATE PROCEDURE PRODUCTOS_SELECCIONESEUROPA()
SELECT *
FROM PRODUCTO
WHERE categoría = 'PAIS' AND seccion = 'EUROPA';

call PRODUCTOS_SELECCIONESEUROPA();

 -- Listar Registros de Club Inglaterra
 CREATE PROCEDURE PRODUCTOS_CLUBINGLATERRA()
SELECT *
FROM PRODUCTO
WHERE categoría = 'CLUB' AND seccion = 'LIGA_INGLESA';

CALL PRODUCTOS_CLUBINGLATERRA();


 -- Listar Registros de Club Italia
 CREATE PROCEDURE PRODUCTOS_CLUBITALIA()
SELECT *
FROM PRODUCTO
WHERE categoría = 'CLUB' AND seccion = 'LIGA_ITALIA';

CALL PRODUCTOS_CLUBITALIA();


 -- Listar Registros de Club españa
CREATE PROCEDURE PRODUCTOS_CLUBESPANA()
SELECT *
FROM PRODUCTO
WHERE categoría = 'CLUB' AND seccion = 'LIGA_ESPAÑA';

CALL PRODUCTOS_CLUBESPANA();


SELECT * FROM PRODUCTO;

 -- Listar Registros de Club alemania
 CREATE PROCEDURE PRODUCTOS_CLUBALEMANIA()
SELECT *
FROM PRODUCTO
WHERE categoría = 'CLUB' AND seccion = 'LIGA_ALEMANIA';

CALL PRODUCTOS_CLUBALEMANIA();

 CREATE PROCEDURE PRODUCTOS_CLUBBRASIL()
SELECT *
FROM PRODUCTO
WHERE categoría = 'CLUB' AND seccion = 'LIGA_BRASIL';

CALL PRODUCTOS_CLUBBRASIL();

 CREATE PROCEDURE PRODUCTOS_CLUBARGENTINA()
SELECT *
FROM PRODUCTO
WHERE categoría = 'CLUB' AND seccion = 'LIGA_ARGENTINA';

CALL PRODUCTOS_CLUBARGENTINA();

/PROCEDIMIENTO DE ACTUALIZAR producto/

create PROCEDURE SP_ACTUALIZAR_PRODUCTO(
in codPro int ,
in descrip1	varchar(100) ,
in precioC	DECIMAL(10,2) ,
in cat	varchar(15) ,
in sec varchar(30) ,
in stockM int ,
in urlImagen	VARCHAR(1000) 
)
UPDATE PRODUCTO
SET 
 descripción=descrip1 ,
 precio=precioC ,
 categoría=cat,
 seccion=sec,
 stockTallaM=stockM,
 urlImagen=urlImagen


WHERE PRODUCTO.id_P = codPro;


CALL SP_ACTUALIZAR_PRODUCTO(1,'Andre Carrillo - Perú 2018','79.99','PAIS','SUDAMERICA','4','https://confeccionesmafer.pe/wp-content/uploads/2018/08/camiseta-peru.jpg');

CALL SP_ACTUALIZAR_PRODUCTO(1,'CAMISETA ARGENTINA 2022','S','99.99','PAIS','10','https://library.sportingnews.com/styles/crop_style_16_9_mobile_2x/s3/2022-08/-62ae8877-061b-4ce9-a544-d7cc41bb427a.png?itok=pvmUfzrf');

SELECT * FROM PRODUCTO;


/PROCEDIMIENTO DE EMLIMINAR EMPLEADO/
CREATE PROCEDURE SP_ELIMINAR_PRODUCTO(
    IN codProd INT
)
DELETE FROM PRODUCTO WHERE id_P = codProd;

CALL SP_ELIMINAR_PRODUCTO(1);

/PROCEDIMIENTO DE LISTar PRODUCTO/

CREATE PROCEDURE SP_LISTAR_PRODUCTO()
SELECT * FROM PRODUCTO;

CALL SP_LISTAR_PRODUCTO();

/PROCEDIMIENTO ALMACENADO PARA BUSCAR UN CLIENTE POR CODIGO/

CREATE PROCEDURE SP_BUSCAR_PRODUCTO_POR_CODIGO(
    IN codProd INT
)
SELECT * FROM PRODUCTO WHERE PRODUCTO.id_P = codProd;


CALL SP_BUSCAR_PRODUCTO_POR_CODIGO(1);

/=====================================================================================================================/

DROP TABLE IF EXISTS USUARIO;
CREATE TABLE USUARIO (
  COD_USU INT NOT NULL AUTO_INCREMENT,  -- ID del usuario
  NOM_USU VARCHAR(30) DEFAULT NULL,     -- Nombre del usuario
  APE_USU VARCHAR(50) DEFAULT NULL,     -- Apellido del usuario
  DNI_USU CHAR(8) NOT NULL,             -- DNI del usuario
  EDA_USU SMALLINT DEFAULT NULL,        -- Edad del usuario
  LOG_USU VARCHAR(15) DEFAULT NULL,     -- Nombre de usuario (login)
  PAS_USU VARCHAR(15) DEFAULT NULL,     -- Contraseña
  CORREO_USU VARCHAR(100) DEFAULT NULL, -- Correo electrónico
  EST_USU CHAR(1) DEFAULT NULL,         -- Estado del usuario (activo/inactivo)
  PRIMARY KEY (COD_USU)                 -- Clave primaria
);


/*
INSERTANDO REGISTROS A LA TABLA USUARIO
*/
-- Insertando 3 administradores
INSERT INTO USUARIO VALUES (1, 'Soraya', 'Ugarte Villanueva', '78301031', 22, 'adminA', 'admiA123', 'soraya@gmail.com', 1);
INSERT INTO USUARIO VALUES (2, 'Camilo', 'Flores Ramos', '40138457', 24, 'adminB', 'admiB123', 'camilo@gmail.com', 1);
INSERT INTO USUARIO VALUES (3, 'Soledad', 'Espinal Nolasco', '78307899', 25, 'adminC', 'admiC123', 'soledad@gmail.com', 1);

-- Insertando 4 usuarios de ventas
INSERT INTO USUARIO VALUES (4, 'Miguel', 'Rodríguez Pérez', '78309234', 30, 'ventaA', 'ventaA123', 'miguel@example.com', 1);
INSERT INTO USUARIO VALUES (5, 'Juan', 'Martínez López', '40127654', 28, 'ventaB', 'ventaB123', 'juan@example.com', 1);
INSERT INTO USUARIO VALUES (6, 'Carlos', 'González Gómez', '78305432', 26, 'ventaC', 'ventaC123', 'carlos@example.com', 1);
INSERT INTO USUARIO VALUES (7, 'Laura', 'Pérez Sánchez', '40127890', 29, 'ventaD', 'ventaD123', 'laura@example.com', 1);

SELECT * FROM USUARIO;

CREATE PROCEDURE SP_ACCESO_USUARIO
( in login varchar(15),
  in  clave varchar(15)
)
SELECT * FROM USUARIO WHERE LOG_USU=LOGIN AND PAS_USU=CLAVE;

CALL SP_ACCESO_USUARIO ('adminA','admiA123');