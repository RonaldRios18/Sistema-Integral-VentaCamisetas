// Arreglo para almacenar los productos en el carrito
let carrito = JSON.parse(localStorage.getItem("carrito")) || [];
// Contador para llevar el número total de productos en el carrito
let contador = carrito.reduce((total, item) => total + item.cantidad, 0);

// Función para agregar un producto al carrito
function agregarAlCarrito(button) {
  // Obtener el elemento del producto y sus atributos (nombre y precio)
  const producto = button.parentElement;
  const nombre = producto.getAttribute("data-nombre");
  const precio = parseFloat(producto.getAttribute("data-precio"));

  // Verificar si el producto ya está en el carrito
  const itemCarrito = carrito.find((item) => item.nombre === nombre);
  if (itemCarrito) {
    // Si ya está en el carrito, aumentar la cantidad
    itemCarrito.cantidad++;
  } else {
    // Si no está, añadir el producto al carrito con cantidad 1
    carrito.push({ nombre, precio, cantidad: 1 });
  }

  // Incrementar el contador de productos
  contador++;
  localStorage.setItem("carrito", JSON.stringify(carrito));
  mostrarListaCarrito();
  actualizarContador();
  abrirCarrito();
}

// Función para mostrar u ocultar el carrito
function mostrarCarrito() {
  const carritoDiv = document.getElementById("carrito");
  // Alternar entre mostrar y ocultar el carrito
  carritoDiv.style.display =
    carritoDiv.style.display === "block" ? "none" : "block";
}

// Función para abrir el carrito (mostrarlo)
function abrirCarrito() {
  const carritoDiv = document.getElementById("carrito");
  carritoDiv.style.display = "block";
}

// Función para mostrar la lista de productos en el carrito
function mostrarListaCarrito() {
  const listaCarrito = document.getElementById("lista-carrito");
  const total = document.getElementById("total");
  listaCarrito.innerHTML = "";
  let totalPrice = 0;

  // Recorrer cada producto en el carrito y mostrarlo
  carrito.forEach((item) => {
    const li = document.createElement("li");

    // Crear un input para permitir cambiar la cantidad del producto
    const cantidadInput = document.createElement("input");
    cantidadInput.type = "number";
    cantidadInput.value = item.cantidad;
    cantidadInput.min = 1;
    cantidadInput.style.width = "50px";

    // Actualizar la cantidad del producto cuando se cambie el valor en el input
    cantidadInput.addEventListener("change", () => {
      const nuevaCantidad = parseInt(cantidadInput.value);
      if (nuevaCantidad > 0) {
        const diferencia = nuevaCantidad - item.cantidad;
        item.cantidad = nuevaCantidad;
        contador += diferencia;
      } else {
        // Si la nueva cantidad es 0 o menos, eliminar el producto del carrito
        contador -= item.cantidad;
        carrito = carrito.filter((i) => i.nombre !== item.nombre);
      }
      // Guardar el carrito en Local Storage
      localStorage.setItem("carrito", JSON.stringify(carrito));
      // Actualizar la lista y el contador después del cambio
      mostrarListaCarrito();
      actualizarContador();
    });

    // Mostrar el nombre del producto, precio y el input de cantidad
    li.textContent = `${item.nombre} - S/${item.precio.toFixed(2)} x `;
    li.appendChild(cantidadInput);
    listaCarrito.appendChild(li);
    totalPrice += item.precio * item.cantidad;
  });

  // Mostrar el precio total en el carrito
  total.textContent = `Total: S/${totalPrice.toFixed(2)}`;
}

// Función para actualizar el contador visible del carrito
function actualizarContador() {
  const contadorElemento = document.getElementById("contador-carrito");
  contadorElemento.textContent = contador;
}

// Función para vaciar el carrito
function vaciarCarrito() {
  carrito = [];
  contador = 0;
  localStorage.removeItem("carrito");
  mostrarListaCarrito();
  actualizarContador();
  ocultarCarrito();
}

// Función para ocultar el carrito
function ocultarCarrito() {
  const carritoDiv = document.getElementById("carrito");
  carritoDiv.style.display = "none";
}

// Función para proceder al pago
function pagar() {
  // Guardar los productos del carrito en el almacenamiento local
  localStorage.setItem("carrito", JSON.stringify(carrito));
  // Redirigir a la página de pago
  window.location.href = "pago.jsp";
}

// Cargar el carrito al iniciar la página
window.onload = function () {
  mostrarListaCarrito();
  actualizarContador();
};

// Variables para el control del carrusel de diapositivas
let slideIndex = 1;

// Función para mostrar una diapositiva específica
function mostrarDiapositivas(n) {
  let diapositivas = document.getElementsByClassName("miCarousel");
  let indicadores = document.getElementsByClassName("indicador");

  // Volver al inicio si se supera el número de diapositivas
  if (n > diapositivas.length) {
    slideIndex = 1;
  }
  // Ir a la última si el índice es menor que 1
  if (n < 1) {
    slideIndex = diapositivas.length;
  }

  // Ocultar todas las diapositivas e indicadores activos
  for (let i = 0; i < diapositivas.length; i++) {
    diapositivas[i].style.display = "none";
    indicadores[i].className = indicadores[i].className.replace(" active", "");
  }
  // Mostrar la diapositiva y activar el indicador actual
  diapositivas[slideIndex - 1].style.display = "block";
  indicadores[slideIndex - 1].className += " active";
}

// Función para avanzar a la siguiente diapositiva
function siguienteDiapositiva(n) {
  mostrarDiapositivas((slideIndex += n));
}

// Función para ir a una diapositiva específica
function diapositivaActual(n) {
  mostrarDiapositivas((slideIndex = n));
}

// Mostrar la primera diapositiva al cargar la página
mostrarDiapositivas(slideIndex);

// Avanzar a la siguiente diapositiva automáticamente cada 3 segundos
setInterval(() => {
  siguienteDiapositiva(1);
}, 3000);

// Función para redirigir a la página de un producto específico
function cargarPaginaProducto(url) {
  window.location.href = url;
}




//carrusel de logos 
const carruselContenido = document.querySelector('.carrusel-contenido');
const anterior = document.querySelector('.anterior');
const siguiente = document.querySelector('.siguiente');

let posicionActual = 0;

siguiente.addEventListener('click', () => {
  posicionActual--;
  carruselContenido.style.transform = `translateX(${posicionActual * 100}px)`;
});

anterior.addEventListener('click', () => {
  posicionActual++;
  carruselContenido.style.transform = `translateX(${posicionActual * 100}px)`;
});
