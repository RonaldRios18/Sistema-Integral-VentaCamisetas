// Arreglo para almacenar los productos en el carrito
let carrito = JSON.parse(localStorage.getItem("carrito")) || [];

// Función para agregar un producto al carrito
function agregarAlCarrito(button) {
  const producto = button.parentElement;
  const nombre = producto.getAttribute("data-nombre");
  const precio = parseFloat(producto.getAttribute("data-precio"));

  const itemCarrito = carrito.find((item) => item.nombre === nombre);
  if (itemCarrito) {
    itemCarrito.cantidad++;
  } else {
    carrito.push({ nombre, precio, cantidad: 1 });
  }

  // Guardar el carrito en Local Storage
  localStorage.setItem("carrito", JSON.stringify(carrito));
  mostrarListaCarrito();
  actualizarContador();
  abrirCarrito();
}

// Función para mostrar el carrito
function mostrarCarrito() {
  const carritoDiv = document.getElementById("carrito");
  carritoDiv.style.display =
    carritoDiv.style.display === "block" ? "none" : "block";
}

// Función para mostrar la lista de productos en el carrito
function mostrarListaCarrito() {
  const listaCarrito = document.getElementById("lista-carrito");
  const total = document.getElementById("total");
  listaCarrito.innerHTML = "";
  let totalPrice = 0;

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
        item.cantidad = nuevaCantidad;
      } else {
        // Eliminar el producto del carrito si la cantidad es 0
        carrito = carrito.filter((i) => i.nombre !== item.nombre);
      }
      // Guardar el carrito en Local Storage
      localStorage.setItem("carrito", JSON.stringify(carrito));
      mostrarListaCarrito();
      actualizarContador();
    });

    li.textContent = `${item.nombre} - $${item.precio.toFixed(2)} x `;
    li.appendChild(cantidadInput);
    listaCarrito.appendChild(li);
    totalPrice += item.precio * item.cantidad;
  });

  total.textContent = `Total: $${totalPrice.toFixed(2)}`;
}

// Función para actualizar el contador visible del carrito
function actualizarContador() {
  const contadorElemento = document.getElementById("contador-carrito");
  const totalProductos = carrito.reduce(
    (total, item) => total + item.cantidad,
    0
  );
  contadorElemento.textContent = totalProductos;
}

// Función para vaciar el carrito
function vaciarCarrito() {
  carrito = [];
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
  localStorage.setItem("carrito", JSON.stringify(carrito));
  ocultarCarrito(); // Ocultar el carrito al proceder al pago
  window.location.href = "../pago.html";
}

// Cargar el carrito al iniciar la página
window.onload = function () {
  mostrarListaCarrito();
  actualizarContador();
};

// Función para agregar un nuevo comentario
function agregarComentario(comentariosListaId, button) {
  const opinionDiv = button.closest(".opinion");
  const textarea = opinionDiv.querySelector(".comentario-textarea");
  const listaComentarios = opinionDiv.querySelector(`#${comentariosListaId}`);

  if (textarea.value.trim()) {
    const comentario = textarea.value.trim();
    const li = document.createElement("li");
    li.textContent = comentario;

    // Crear botón de eliminar con imagen
    const eliminarBtn = document.createElement("button");
    eliminarBtn.classList.add("eliminar-btn");

    // Añadir imagen al botón
    const eliminarImg = document.createElement("img");
    eliminarImg.src = "../img/eliminar.png";
    eliminarImg.alt = "Eliminar comentario";
    eliminarImg.style.border = "none";
    eliminarImg.style.width = "30px";
    eliminarBtn.appendChild(eliminarImg);

    eliminarBtn.addEventListener("click", function () {
      listaComentarios.removeChild(li);
    });

    li.appendChild(eliminarBtn);
    listaComentarios.appendChild(li);
    textarea.value = "";
  } else {
    alert("El comentario no puede estar vacío.");
  }
}
