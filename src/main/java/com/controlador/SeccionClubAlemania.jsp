<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Marca aqui</title>
<link rel="stylesheet" href="css/styles.css" />
<link rel="shortcut icon" href="imagenes/logo.png" type="image/png" />
<link rel="stylesheet" href="css/desplegable.css">

</head>
<body>
	<header>
      <a href="index.html">
        <img src="img/logo.png" alt="" id="logo-pagina" />
      </a>
       <nav>
           <ul>
          <li><a href="paginaProducto.jsp">INICIO</a></li>

          
          <ul style="display: block;">
          
          
          <li class="menuhorizontal"> 
          <a href="" style="text-align: center;">CLUB</a>
                    <ul class="menuvertical">
                        <li><a href="SeccionClubInglaterra.jsp">Liga Inglesa</a></li>
          <li><a href="SeccionClubItalia.jsp">Liga Italia</a></li>
     <li><a href="SeccionClubEspana.jsp">Liga España</a></li>
          <li><a href="SeccionClubAlemania.jsp">Liga Alemania</a></li>
           <li><a href="SeccionClubBrasil.jsp">Liga Brasil</a></li>
          <li><a href="SeccionClubArgentina.jsp">Liga Argentina</a></li>
                    </ul>
                </li>
                
                
         
          </ul>
          
          <li class="menuhorizontal"> 
          <a href="">PAÍS</a>
                    <ul class="menuvertical">
                   <li><a href="seccionPaisSudamerica.jsp">Sudamerica</a></li>
          <li><a href="seccionPaisEuropa.jsp">Europa</a></li>
                    </ul>
                </li>
          
        
          
          
          
          
          
          
          </li>
          <li><a href="Opiniones/opiniones.html">CONTACTANOS</a></li>
        </ul>
      </nav>
      
      
      <div style="position: relative">
        <img
          src="imagenes/iconCarrito.png"
          alt="Logo del Carrito"
          id="logo-carrito"
          onclick="mostrarCarrito()"
        />
        <span
          id="contador-carrito"
          style="
            position: absolute;
            top: -10px;
            right: -10px;
            background: red;
            color: white;
            border-radius: 50%;
            padding: 5px 10px;
            font-size: 14px;
          "
          >0</span
        >
      </div>

      <div id="carrito" class="carrito" style="display: none">
        <h2>Carrito de Compras</h2>
        <ul id="lista-carrito"></ul>
        <p id="total" class="total"></p>
        <button onclick="vaciarCarrito()" class="vaciar-btn">
          Vaciar Carrito
        </button>
        <button onclick="pagar()" class="pagar-btn">Pagar</button>
      </div>
    </header>

    <!-- AQUI SE HARA EL CARUSEL -->
    

    <main>
    
    <h2 style="text-align: center; font-family: monospace; font-size: 3rem;">Alemania</h2>
      <div class="productos-container">
        <div
          class="producto"
          data-nombre="Lewandowski - Bayer Munich 2015"
          data-precio="119.99"
        >
          <img style="height: 227px; width: 270px;"
            src="https://tse4.mm.bing.net/th?id=OIP.grujzRcQob_liNawEmbhUAHaHa&pid=Api&P=0&h=180"
            alt="Camiseta 57"
          />
          <h3>Lewandowski - Bayer Munich 2015</h3>
          <p>Precio: S/ 119.99</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Ribery - Bayer Munich 2013"
          data-precio="119.99"
        >
          <img style="height: 227px; width: 270px;"
            src="https://tse2.mm.bing.net/th?id=OIP.hgUe3k3rtwY787PxK3h24gAAAA&pid=Api&P=0&h=180"
            alt="Camiseta 58"
          />
          <h3>Ribery - Bayer Munich 2013</h3>
          <p>Precio: S/ 119.99</p>
          <button style="margin-top: 19px;" onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Reus - Borussia Dormunt 2012"
          data-precio="129.99"
        >
          <img style="height: 227px; width: 270px;"
            src="https://tse2.mm.bing.net/th?id=OIP.iLUoNSeH89pkrB8l4gFlngHaKd&pid=Api&P=0&h=180"
            alt="Camiseta 59"
          />
          <h3>Reus - Borussia Dormunt 2012</h3>
          <p>Precio: S/129.99</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Dembele - Borussia Dormunt 2016"
          data-precio="129.99"
        >
          <img style="height: 227px; width: 270px;"
            src="https://tse2.mm.bing.net/th?id=OIP.YUMYLvEddjtVeiIAo0BQXQHaJF&pid=Api&P=0&h=180"
            alt="Camiseta 60"
          />
          <h3>Dembele - Borussia Dormunt 2016</h3>
          <p>Precio: S/129.99</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>




    

        <div
          class="producto"
          data-nombre="Farfán - Schalke 04 2008"
          data-precio="129.99"
        >
          <img style="height: 227px; width: 270px;"
            src="https://classic-shirts.com/eng_pl_2008-10-FC-SCHALKE-04-FARFAN-SHIRT-XXL-282004_1.jpg"
            alt="Camiseta 61"
          />
          <h3>Farfán - Schalke 04 2008</h3>
          <p>Precio: S/129.99</p>
          <button style="margin-top: 19px;" onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Pizarro - Werder Bremer 1999"
          data-precio="129.99"
        >
          <img style="height: 227px; width: 270px;"
            src="https://tse2.mm.bing.net/th?id=OIP.BD8lN1NRHXe6ytBusqRDHgHaFs&pid=Api&P=0&h=180"
            alt="Camiseta 62"
          />
          <h3>Pizarro - Werder Bremer 1999</h3>
          <p>Precio: S/129.99</p>
          <button style="margin-top: 19px;" onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

        <div
          class="producto"
          data-nombre="Arturo Vidal - Bayer Leverkusen 2011"
          data-precio="119.99"
        >
          <img style="height: 227px; width: 270px;"
            src="https://tse3.mm.bing.net/th?id=OIP.RX7D0Dt7u5B99jHNVLV_sQHaJ8&pid=Api&P=0&h=180"
            alt="Camiseta 63"
          />
          <h3>Arturo Vidal - Bayer Leverkusen 2011</h3>
          <p>Precio: S/119.99</p>
          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>

     
        
        
        
      </div>
      
      
      
        
    </main>

    <footer>
      <div class="footer-section">
        <h3>GARANTÍAS</h3>
        <ul>
          <li>
            <a
              href=""
              target="_blank"
              >Términos y Condiciones</a
            >
          </li>
          <li>
            <a
              href=""
              target="_blank"
              >Términos de Garantía</a
            >
          </li>
          <li>
            <a
              href=""
              target="_blank"
              >Reclamos</a
            >
          </li>
          <li>
            <a
              href=""
              target="_blank"
              >Modalidades de Pago</a
            >
          </li>
        </ul>
      </div>

      <div class="footer-section">
        <h3>ACERCA DE NOSOTROS</h3>
        <ul>
          <li>
            <a
              href=""
              target="_blank"
              >Soporte Técnico</a
            >
          </li>
          <li>
            <a
              href=""
              target="_blank"
              >Nuestros Locales</a
            >
          </li>
          <li>
            <a href="" target="_blank"
              >Sobre Nosotros</a
            >
          </li>
        </ul>
        <div class="footer-logos">
          <a
            href=""
            target="_blank"
            title="Facebook"
          >
            <img src="imagenes/logofb.png" alt="Logo Facebook" />
          </a>
          <a
            href=""
            target="_blank"
            title="Instagram"
          >
            <img src="imagenes/logoig.png" alt="Logo Instagram" />
          </a>
          <a
            href=""
            target="_blank"
            title="YouTube"
          >
            <img src="imagenes/logoyt.png" alt="Logo YouTube" />
          </a>
        </div>
      </div>

      <div class="footer-section">
        <h3>UBÍCANOS</h3>
        <p>
          <a
            href="https://www.google.com/maps/place/CIBERTEC-+Sede+San+Juan+de+Lurigancho/@-11.9809484,-77.0071707,17.5z/data=!4m6!3m5!1s0x9105c5639b5e5631:0x92e4873e7f233e35!8m2!3d-11.9805945!4d-77.0056069!16s%2Fg%2F11bxfhw4gy?entry=ttu"
            target="_blank"
          >
            3043, Auxiliar Av. Próceres de la Independencia 3023, San Juan de
            Lurigancho 15419
          </a>
        </p>
        <p>Esta página permite pagos online con:</p>
        <div class="payment-logos">
          <img src="imagenes/BCPlogo.png" alt="BCP Logo" class="bcp-logo" />
          <img src="imagenes/logoVisa.png" alt="Visa Logo" />
          <img src="imagenes/yapeLOGO.png" alt="Yape Logo" />
        </div>
      </div>

      <div class="footer-section">
        <h3>CONTACTOS</h3>
        <ul>
          <li>
            <a href="mailto:ventas@impacto.com.pe"
              >I202406876@cibertec.edu.pe</a
            >
          </li>
          <li>
            <a href="mailto:ventas@impacto.com.pe"
              >I2024@cibertec.edu.pe</a
            >
          </li>
        </ul>
      </div>
    </footer>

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
</html>