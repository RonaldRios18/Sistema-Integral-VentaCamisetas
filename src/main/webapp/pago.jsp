<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pago</title>
<link rel="stylesheet" href="css/pago.css" />
<script src="js/pago.js" defer></script>
</head>
<body>
	<header>
      <a href="index.html">
        <img src="imagenes/logo.png" alt="Logo" class="logo" />
      </a>
      <h1>Mi Carrito de Compras</h1>
    </header>

    <div class="container">
      <div class="productos">
        <h2>Productos en tu Carrito</h2>
        <ul id="lista-pedido"></ul>
      </div>

      <div class="metodo-pago">
        <form id="form-datos-comprador" action="gestioncliente?menu=Cliente" method="post">
          <h3>Datos del Comprador</h3>
          
          <label for="nombres">DNI</label>
          <input type="text" id="nombres" name="dni" placeholder="Ingresa tu N° de DNI" />
          
          <label for="nombres">Nombres</label>
          <input type="text" id="nombres" name="nombre" placeholder="Ingresa tus nombres" />

          <label for="apellido">Apellidos</label>
          <input
            type="text"
            id="apellidos"
            name="apellido"
            placeholder="Ingresa tus apellidos"
          />
          
          <label for="nombres">Correo</label>
          <input type="text" id="nombres" name="correo" placeholder="Ingresa tu correo" />
          
          <label for="nombres">N° de celular</label>
          <input type="text" id="nombres" name="numcel" placeholder="Ingresa tus nombres" />
          
          <label for="nombres">Genero</label>
          <input type="text" id="nombres" name="sexo" placeholder="Ingresa tus nombres" />

          <label for="direccion">Dirección</label>
          <input
            type="text"
            id="direccion"
            name="direccion"
            placeholder="Ingresa tu dirección"
          />
        

        

        <div id="metodo-pago-container">
          <h3>Elige tu método de pago</h3>
          <div class="metodos">
            <input type="radio" name="metodo" id="tarjeta" value="tarjeta" />
            <label for="tarjeta">Tarjeta de Crédito/Débito</label>
          </div>
          <div class="metodos">
            <input type="radio" name="metodo" id="paypal" value="paypal" />
            <label for="paypal">Pago en efectivo</label>
          </div>
          <div class="metodos">
            <input type="radio" name="metodo" id="efectivo" value="efectivo" />
            <label for="efectivo">Yape</label>
          </div>
        </div>
        <button type="submit" name="accion" value="AgregarPago" id="btn-pagar">Pagar</button>
       </form>
       <!-- <div id="total-pago-container">
          <h3>Resumen del Pago</h3>
          <p id="total-pago">Total a pagar: S/0.00</p>
        </div>-->
      </div>
     

    <footer class="footer">
      <p>Todos los derechos reservados &copy; Camisetas-T'Shft</p>
    </footer>
</body>
</html>