<!doctype html>
<html lang="es">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <title>Inicio</title>
    <style>
      .dropdown {
        position: relative; /* Para que esté dentro de la barra de navegación */
      }
      /* Aseguramos que el dropdown esté siempre en la parte superior derecha */
      .dropdown-menu {
        border: 2px solid red;  /* Para ver claramente el dropdown */
      }
    </style>
  </head>
  <body style="height: auto;">

    <!-- Barra de navegación centrada -->
    <nav class="navbar navbar-expand-lg navbar-light bg-secondary">
      <div class="container-fluid">
        <ul class="navbar-nav">
          <li class="nav-item">
            <a style="margin-left: 10px; border: none;" class="btn btn-outline-light" aria-current="page" href="#">Inicio</a>
          </li>
        </ul>

        <!-- Dropdown en la parte derecha de la barra de navegación -->
        <div class="dropdown ms-auto">
          <button style="border: none" class="btn btn-outline-light dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
            Bienvenido(a).. ${usuario.getNom_usu()}
          </button>
          <div class="dropdown-menu text-center">
            <a class="dropdown-item" href="#">    
              <img src="imagenes/user2.png" alt="Usuario" width="60" />
            </a>
            <a class="dropdown-item" href="#">${usuario.getLog_usu()}</a>
            <a class="dropdown-item" href="#">${usuario.getCorreo_usu()}</a>
            <div class="dropdown-divider"></div>
            <form action="gestionusuario" method="post">
              <button name="accion" value="Salir" class="dropdown-item" type="submit">Salir</button>
            </form>
          </div>
        </div>
      </div>
    </nav>

    <!-- Contenedor principal para las secciones centradas -->
    <div class="container mt-5 text-center">
      <h1 class="text-center mb-4">Bienvenido</h1>
      
      <!-- Contenedor de las secciones centradas -->
      <div class="row justify-content-center mt-4">
        <!-- Sección de Empleados -->
        <div class="col-12 col-md-4 text-center mb-4">
          <img src="imagenes/empleado.png" alt="Empleados" class="img-fluid mb-3" style="max-height: 150px;">
          <h3>Empleados</h3>
          <a href="gestionempleado?menu=Empleado&accion=Listar" class="btn btn-outline-primary" target="myFrame">Ver Empleados</a>
        </div>
        
        <!-- Sección de Clientes -->
        <div class="col-12 col-md-4 text-center mb-4">
          <img src="imagenes/cliente.png" alt="Clientes" class="img-fluid mb-3" style="max-height: 150px;">
          <h3>Clientes</h3>
          <a href="gestioncliente?menu=Cliente&accion=Listar" class="btn btn-outline-primary" target="myFrame">Ver Clientes</a>
        </div>
        
        <!-- Sección de Productos -->
        <div class="col-12 col-md-4 text-center mb-4">
          <img src="imagenes/camiseta.jpg" alt="Productos" class="img-fluid mb-3" style="max-height: 150px;">
          <h3>Productos</h3>
          <a href="gestionproducto?menu=Producto&accion=Listar" class="btn btn-outline-primary" target="myFrame">Ver Productos</a>
        </div>
      </div>
    </div>

    <!-- Iframe donde se cargan las opciones seleccionadas -->
    <div class="m-4" style="height:550px;">
      <iframe name="myFrame" style="height:100%; width: 100%; border: none"></iframe>
    </div>

  </body>
</html>
