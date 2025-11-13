<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Marca aqui</title>
 <link rel="stylesheet" href="css/styles.css">
<link rel="shortcut icon" href="imagenes/logo.png" type="image/png" />
<style>

.miCarrusel img {
 width: 800px;
 height: 1000px;
 
 }
</style>

</head>
<link rel="stylesheet" href="css/desplegable.css">
<body>
<!-- Header -->
	<%@ include file="nav.jsp" %>
<!--  -->

    <!-- AQUI SE HARA EL CARUSEL -->
    <div class="carousel">
      <div class="miCarousel" >
        <img
          src="https://phantom-marca.unidadeditorial.es/1e8fc8045e3177c467efb8c902a31f3a/resize/828/f/jpg/assets/multimedia/imagenes/2021/01/11/16103671190112.jpg"
          alt="imagen-1"
        />
      </div>
      <div class="miCarousel">
        <img
          src="https://img.planetafobal.com/2022/07/liga-espanola-equipaciones-temporada-2022-23-tyb.jpg"
          alt="imagen-2"
        />
      </div>
      <div class="miCarousel">
        <img
          src="https://imgmedia.libero.pe/1200x660/libero/original/2024/03/13/65f2087711bb376bf307a97f.webp"
          alt="imagen-3"
        />
      </div>
      <div class="miCarousel">
        <img
          src="https://www.futboltotal.com.mx/wp-content/uploads/2022/08/playeras-mexico.jpg"
          alt="imagen-4"
        />
      </div>
      <div class="miCarousel">
        <img
          src="https://tmb.canchaenmancha.com/FWjtNuaLBjTsYMhu5UKdUtW_YfY=/1200x712/filters:format(webp)/https://content.canchaenmancha.com/wp-content/uploads/2024/03/Camiseta-2024-scaled.jpg"
          alt="imagen-5"
        />
      </div>

      <a class="prev" onclick="siguienteDiapositiva(-1)">&#10094;</a>
      <a class="next" onclick="siguienteDiapositiva(1)">&#10095;</a>

      <div class="elements">
        <span class="indicador" onclick="diapositivaActual(1)"></span>
        <span class="indicador" onclick="diapositivaActual(2)"></span>
        <span class="indicador" onclick="diapositivaActual(3)"></span>
        <span class="indicador" onclick="diapositivaActual(4)"></span>
        <span class="indicador" onclick="diapositivaActual(5)"></span>
      </div>
    </div>


<div class="carrusel" style="  text-align: center; margin-left: 90px;" >
  <div class="carrusel-contenido" style=" display: flex; padding-top: 70px; padding-bottom: 70px;   " >
    <div class="logo" style="width:75px; height:75px; margin-left: 25px;  padding-left: 60px; " >

      <a href="datosproducto?menu=LigaInglesa&accion=Listar" ><img src="https://banner2.cleanpng.com/20180601/plw/kisspng-premier-league-england-national-football-team-live-5b10ebe5a94620.9186064015278356216934.jpg" alt="" width="50px" ></a>
    </div>
    <div class="logo"style="margin-left: 25px;  margin-right: 25px">
     <a href="datosproducto?menu=LigaEspana&accion=Listar"  > <img src="https://tse2.mm.bing.net/th?id=OIP.vJQINPuLp9B6LytfTsTvjgHaHa&pid=Api&P=0&h=180" alt="" width="75px" ></a>
    </div>
    
     <div class="logo"style="margin-left: 25px;  margin-right: 25px">
      <a href="datosproducto?menu=LigaItalia&accion=Listar" ><img src="https://tse4.mm.bing.net/th?id=OIP.67ZWOnURn94I0H0zI8dGZgHaHa&pid=Api&P=0&h=180" alt="" width="75px"></a>
    </div>
    
     <div class="logo"style="margin-left: 50px;  margin-right: 50px">
     <a href="datosproducto?menu=LigaAlemana&accion=Listar" > <img src="https://tse4.mm.bing.net/th?id=OIP.hkd2gUMUE7EfjZd4G06_eAHaHZ&pid=Api&P=0&h=180" alt="" width="75px"></a>
    </div>
    
     <div class="logo"style="margin-left: 25px;  margin-right: 25px">
      <a href="datosproducto?menu=LigaBrasil&accion=Listar" ><img src="https://tse1.mm.bing.net/th?id=OIP.uqzVORsNW4cfNGDG7sL9NwHaHa&pid=Api&P=0&h=180" alt="" width="75px"></a>
    </div>
    
     <div class="logo"style="margin-left: 25px;  margin-right: 25px">
     <a  href="datosproducto?menu=LigaArgentina&accion=Listar"> <img src="https://2.bp.blogspot.com/-21SqcX9Hq9E/XsTHbtaun_I/AAAAAAACTW0/2ZTdyv14iSk69XRoj7dsxM1IPSf0G86EACLcBGAsYHQ/s738/all-new-liga-argentina-logo-3.jpg" alt="" width="75px"></a>
    </div>
    
     <div class="logo"style="margin-left: 25px;  margin-right: 25px">
     <a href="datosproducto?menu=LigaSudamerica&accion=Listar" > <img src="https://logodownload.org/wp-content/uploads/2019/12/conmebol-logo-0.png" alt="" width="75px"></a>
    </div>
    
     <div class="logo"style="margin-left: 25px;  margin-right: 25px">
      <a href="datosproducto?menu=LigaEuropa&accion=Listar" ><img src="https://tse4.mm.bing.net/th?id=OIP.U0iqmh4asBsFftkEVbYOcAHaHa&pid=Api&P=0&h=180" alt="" width="75px"></a>
    </div>
   
    
    
    </div>

</div>


    <main>
      <div class="productos-container">
        <div
          class="producto"
          data-nombre="Camiseta Local Selección Peruana 2024 Adulto"
          data-precio="207"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/21b170d07f8a448eaadcbf6a459088f3_9366/Camiseta_Local_Seleccion_Peruana_2024_Adulto_Blanco_IQ2442_01_laydown.jpg"
            alt="Camiseta 1"
          />
          <h3>Camiseta Local Selección Peruana 2024 Adulto</h3>
          <p>Precio: S/ 207</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Camiseta Local Selección Peruana 2024 Mujer"
          data-precio="207"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/449183eb88de46e7a9fe7f1b594fdd4c_9366/Camiseta_Oficial_Uniforme_de_Local_Alemania_2024_Blanco_IZ1620_HM1.jpg"
            alt="Camiseta 2"
          />
          <h3>Camiseta Oficial Uniforme de Local Alemania 2024</h3>
          <p>Precio: S/ 207</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Camiseta Visitante Selección Peruana 2024 Niños"
          data-precio="167"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/7f952091342f4c77b3ad7dfbb8a4349b_9366/Camiseta_Visitante_Seleccion_Peruana_2024_Ninos_Negro_IQ2446_01_laydown.jpg"
            alt="Camiseta 3"
          />
          <h3>Camiseta Visitante Selección Peruana 2024 Niños</h3>
          <p>Precio: S/167</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Camiseta Local Selección Argentina 24"
          data-precio="197"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/05596cc5f7724da8946f5362652319d0_9366/Camiseta_Local_Seleccion_Argentina_24_Blanco_IP8409_21_model.jpg"
            alt="Camiseta 4"
          />
          <h3>Camiseta Local Selección Argentina 24</h3>
          <p>Precio: S/197</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Camiseta Local Selección Argentina 24 Mujer"
          data-precio="329"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/b410915f07544c19aab9561d2011b85d_9366/Camiseta_Local_Seleccion_Argentina_24_Mujer_Blanco_IP8386_21_model.jpg"
            alt="Camiseta 5"
          />
          <h3>Camiseta Local Selección Argentina 24 Mujer</h3>
          <p>Precio: S/329</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Camiseta Local Selección Colombia 24"
          data-precio="263"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/c8630af9804b44c1a38fbb76a3ab93c5_9366/Camiseta_Local_Seleccion_Colombia_24_Amarillo_IP8279_21_model.jpg"
            alt="Camiseta 6"
          />
          <h3>Camiseta Local Selección Colombia 24</h3>
          <p>Precio: S/263</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Camiseta Local Selección Nacional de México 24"
          data-precio="263"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/ba051eef3daf4ebf8f41c179ca25f7f1_9366/Camiseta_Local_Seleccion_Nacional_de_Mexico_24_Multicolor_IP6377_21_model.jpg"
            alt="Camiseta 7"
          />
          <h3>Camiseta Local Selección Nacional de México 24</h3>
          <p>Precio: S/263</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Camiseta Visitante Jamaica 24"
          data-precio="329"
        >
          <img
            src="https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/a7a6698f443e4a1fa8b6bab2f82160fa_9366/Camiseta_Visitante_Jamaica_24_Negro_IT8534_HM1.jpg"
            alt="Camiseta 8"
          />
          <h3>Camiseta Visitante Jamaica 24</h3>
          <p>Precio: S/329</p>
          <button style="margin-top: 19px;" onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>
      </div>
    </main>

 <!-- Footer -->
	<%@ include file="footer.jsp" %>
<!--  -->

    <div id="carrito" class="carrito">
      <h2>Carrito de Compras</h2>
      <ul id="lista-carrito"></ul>
      <p id="total" class="total"></p>
      <button onclick="vaciarCarrito()" class="vaciar-btn">
        Vaciar Carrito
      </button>
      <button onclick="pagar()" class="pagar-btn">Pagar</button>
    </div>
    <script src="js/scripts.js"></script>
</body>
