<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>TheShoeAddict - Opiniones</title>
    <link rel="stylesheet" href="css/opiniones.css" />
    <link rel="icon" href="imagenes/logo.png" type="image/x-icon" />
    <link rel="stylesheet" href="css/styles.css">
    <link rel="stylesheet" href="css/desplegable.css">
</head>
<body>

  <header>
      <a href="index.html">
        <img src="img/logo.png" alt="" id="logo-pagina" />
      </a>
     <nav>
           <ul>
          <li><a href="datosproducto?menu=paginaProducto&accion=Listar">INICIO</a></li>

          <ul style="display: block;">
          
          
          <li class="menuhorizontal"> 
          <a href="" style="text-align: center;">CLUB</a>
                    <ul class="menuvertical">
                        <li><a href="datosproducto?menu=LigaInglesa&accion=Listar">Liga Inglesa</a></li>
          <li><a href="datosproducto?menu=LigaItalia&accion=Listar">Liga Italia</a></li>
     <li><a href="datosproducto?menu=LigaEspana&accion=Listar">Liga España</a></li>
          <li><a href="datosproducto?menu=LigaAlemana&accion=Listar">Liga Alemania</a></li>
           <li><a href="datosproducto?menu=LigaBrasil&accion=Listar">Liga Brasil</a></li>
          <li><a href="datosproducto?menu=LigaArgentina&accion=Listar">Liga Argentina</a></li>
                    </ul>
                </li>
                
                
         
          </ul>
          
          <li class="menuhorizontal"> 
          <a href="">PAÍS</a>
                    <ul class="menuvertical">
                   <li><a href="datosproducto?menu=Sudamerica&accion=Listar">Sudamerica</a></li>
          <li><a href="datosproducto?menu=Europa&accion=Listar">Europa</a></li>
                    </ul>
                </li>
    
       
          <li><a href="opiniones.jsp">Opiniones</a></li>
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


    <h2 class="titulo-opiniones">CALIFICANOS</h2>

    <div class="seccion-opiniones">
        <div class="opinion">
            <img src="imagenes/usu1.jpg" alt="Avatar de Usuario Cristiano Ronaldo" />
            <h3>Cristiano Ronaldo</h3>
            <p class="texto-comentario">
                ¡Las zapatillas son super comodas y perfectas para correr!
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-1"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-1', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu2.jpeg" alt="Avatar de Usuario Lionel Messi" />
            <h3>Lionel Messi</h3>
            <p class="texto-comentario">
                Gran variedad de modelos y colores, algo para todos los gustos.
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-2"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-2', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu3.jpeg" alt="Avatar de Usuario Neymar Jr" />
            <h3>Neymar Jr</h3>
            <p class="texto-comentario">
                La calidad es excelente, se nota en cada detalle.
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-3"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-3', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu4.jpg" alt="Avatar de Usuario Paolo Guerrero" />
            <h3>Paolo Guerrero</h3>
            <p class="texto-comentario">
                Me encantan mis nuevas zapatillas, son elegantes y versatiles.
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-4"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-4', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu5.png" alt="Avatar de Usuario Kylian Mbappé" />
            <h3>Kylian Mbappé</h3>
            <p class="texto-comentario">
                Compre un par y la entrega fue muy rapida, ¡super satisfecho!
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-5"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-5', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu6.jpg" alt="Avatar de Usuario James Rodriguez" />
            <h3>James Rodriguez</h3>
            <p class="texto-comentario">
                Buen servicio👍 son de confianza se los recomiendo 100%
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-6"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-6', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu7.jpeg" alt="Avatar de Usuario Daddy Yankee" />
            <h3>Daddy Yankee</h3>
            <p class="texto-comentario">
                La talla no corresponde con la tabla, tuve que devolverlas.
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-7"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-7', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu8.png" alt="Avatar de Usuario Nicky Jam" />
            <h3>Nicky Jam</h3>
            <p class="texto-comentario">
                El envio tarda más de lo esperado, muy decepcionante.
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-8"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-8', this)"
            >
                Agregar Comentario
            </button>
        </div>

        <div class="opinion">
            <img src="imagenes/usu9.jpg" alt="Avatar de Usuario Vinicius Jr" />
            <h3>Vinicius Jr</h3>
            <p class="texto-comentario">
                La plantilla se desgasta rapidamente, no esperaba eso de esta marca.
            </p>
            <ul class="comentarios-lista" id="comentarios-lista-9"></ul>
            <textarea
                class="comentario-textarea"
                placeholder="Escribe tu comentario..."
            ></textarea>
            <button
                class="comentario-btn"
                onclick="agregarComentario('comentarios-lista-9', this)"
            >
                Agregar Comentario
            </button>
        </div>
    </div>

  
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
              >I202406570@cibertec.edu.pe</a
            >
          </li>
        </ul>
      </div>
    </footer>
    <script src="js/opiniones.js"></script>

</body>
</html>