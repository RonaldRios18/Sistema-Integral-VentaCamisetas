document.addEventListener("DOMContentLoaded", () => {
  const listaPedido = document.getElementById("lista-pedido");
  const totalPago = document.getElementById("total-pago");

  const carrito = JSON.parse(localStorage.getItem("carrito")) || [];

  if (carrito.length === 0) {
    listaPedido.innerHTML = "<li>No hay productos en el carrito.</li>";
  } else {
    let totalPrice = 0;
    carrito.forEach((item) => {
      const li = document.createElement("li");
      li.textContent = `${item.nombre} (x${item.cantidad}) - $${(
        item.precio * item.cantidad
      ).toFixed(2)}`;
      listaPedido.appendChild(li);
      totalPrice += item.precio * item.cantidad;
    });

    totalPago.textContent = `Total a pagar: $${totalPrice.toFixed(2)}`;
  }

  // Evento al hacer clic en el botón de pagar
  const botonPagar = document.getElementById("btn-pagar");

  // Asegúrate de que solo se agregue una vez el evento
  botonPagar.removeEventListener("click", pagarAhora); // Asegúrate de que no esté agregado previamente
  botonPagar.addEventListener("click", pagarAhora);
});

let carrito = JSON.parse(localStorage.getItem("carrito")) || [];

// Función para agregar productos al carrito
function agregarAlCarrito(nombreProducto, precio) {
  const index = carrito.findIndex((item) => item.nombre === nombreProducto);

  if (index !== -1) {
    carrito[index].cantidad += 1;
  } else {
    carrito.push({ nombre: nombreProducto, precio: precio, cantidad: 1 });
  }

  localStorage.setItem("carrito", JSON.stringify(carrito));
  actualizarListaCarrito();
}

// Función para actualizar la lista de productos en el carrito
function actualizarListaCarrito() {
  const listaPedido = document.getElementById("lista-pedido");
  const totalPago = document.getElementById("total-pago");

  listaPedido.innerHTML = "";
  let totalPrice = 0;

  carrito.forEach((item) => {
    const li = document.createElement("li");
    li.textContent = `${item.nombre} (x${item.cantidad}) - $${(
      item.precio * item.cantidad
    ).toFixed(2)}`;
    listaPedido.appendChild(li);
    totalPrice += item.precio * item.cantidad;
  });

  totalPago.textContent = `Total a pagar: $${totalPrice.toFixed(2)}`;
}

// Función para simular la compra y mostrar un mensaje
function pagarAhora() {
  // Mensaje de confirmación de compra
  alert("¡Compra realizada con éxito! Gracias por tu compra.");

  // Vaciamos el carrito
  carrito = [];
  localStorage.setItem("carrito", JSON.stringify(carrito));
  actualizarListaCarrito();

  // Limpiar campos del formulario
  document.getElementById("form-datos-comprador").reset();
}
