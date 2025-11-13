<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
	<!-- Header -->
	<%@ include file="nav.jsp" %>
<!--  -->

    <!-- AQUI SE HARA EL CARUSEL -->
    

    <main>
    
    
    
        <h2 style="text-align: center; font-family: monospace;font-size: 3rem;">Paises Sudamericanos</h2>
      <div class="productos-container">
    
    
     <c:forEach var="datos" items="${pais}">
                    
                          
                    <div
          class="producto"
          data-nombre="${datos.getDescripcion()}"
          data-precio="${datos.getPrecio()}"
        >
          <img style="height: 227px; width: 270px;"
            src="${datos.getUrlImagen()}"
            alt="Camiseta 33"
          />
          <h3>${datos.getDescripcion()}</h3>
          <p>${datos.getPrecio()}</p>
          

          <button onclick="agregarAlCarrito(this)">Agregar al Carrito</button>
        </div>
                    
                    
                </c:forEach>
    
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
</html>