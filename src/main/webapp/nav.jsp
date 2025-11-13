<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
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
</body>
</html>