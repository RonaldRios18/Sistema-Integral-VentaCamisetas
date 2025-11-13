package com.controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.entidad.Empleado;
import com.service.EmpleadoService;

import java.util.ArrayList;

/**
 * Servlet implementation class ServletEmpleado
 */
@WebServlet("/gestionempleado")
public class ServletEmpleado extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Declaración de objetos necesarios
    Empleado obj = new Empleado();
    EmpleadoService servicio = new EmpleadoService();
    int codi;

    // Este método se encarga de la lógica de la petición
    protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String miaccion = request.getParameter("accion");
        String mimenu = request.getParameter("menu");

        try {
            // Si el menú es "Empleado", ejecutamos las acciones
            if (mimenu.equalsIgnoreCase("Empleado")) {
                switch (miaccion) {
                    case "Listar":
                        // Llamamos al servicio para obtener la lista de empleados
                        ArrayList<Empleado> lista = servicio.listaEmpleados();
                        // Agregamos la lista de empleados al request
                        request.setAttribute("datosempleado", lista);
                        // Redirigimos al JSP donde se muestran los empleados
                        request.getRequestDispatcher("MantEmpleado.jsp").forward(request, response);
                        break;

                    case "Agregar":
                        // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
                        String nombre = request.getParameter("nombre");
                        String apellido = request.getParameter("apellido");
                        String cargo = request.getParameter("cargo");
                        String genero = request.getParameter("genero");
                        String departamento = request.getParameter("departamento");
                        String fechaDeIngreso = request.getParameter("fechaDeIngreso");
                        Double salario = Double.parseDouble(request.getParameter("salario"));

                        // Asignamos los valores al objeto
                        obj.setNombre(nombre);
                        obj.setApellido(apellido);
                        obj.setCargo(cargo);
                        obj.setGenero(genero);
                        obj.setDepartamento(departamento);
                        obj.setFechaDeIngreso(fechaDeIngreso);
                        obj.setSalario(salario);

                        // Insertamos el nuevo empleado
                        servicio.insertaEmpleado(obj);
                        // Redirigimos al listado de empleados después de insertar
                        request.getRequestDispatcher("gestionempleado?menu=Empleado&accion=Listar").forward(request, response);
                        break;

                    case "Editar":
                        // Obtener el código del empleado a editar
                        codi = Integer.parseInt(request.getParameter("id"));
                        // Buscar el empleado por su código
                        obj = servicio.buscarEmpleadoxrCodigo(codi);
                        // Establecer el empleado a editar en el request
                        request.setAttribute("miempleado", obj);

                        // Obtener la lista completa de empleados
                        lista = servicio.listaEmpleados();
                        // Pasar la lista de empleados al JSP
                        request.setAttribute("datosempleado", lista);

                        // Redirigir a la página de mantenimiento con el formulario de edición
                        request.getRequestDispatcher("MantEmpleado.jsp").forward(request, response);
                        break;

                    case "Actualizar":  
                        // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
                        String nombre1 = request.getParameter("nombre");
                        String apellido1 = request.getParameter("apellido");
                        String cargo1 = request.getParameter("cargo");
                        String genero1 = request.getParameter("genero");
                        String departamento1 = request.getParameter("departamento");
                        String fechaDeIngreso1 = request.getParameter("fechaDeIngreso");
                        Double salario1 = Double.parseDouble(request.getParameter("salario"));

                        // Asignamos los valores al objeto
                        obj.setCodEmplea(codi);
                        obj.setNombre(nombre1);
                        obj.setApellido(apellido1);
                        obj.setCargo(cargo1);
                        obj.setGenero(genero1);
                        obj.setDepartamento(departamento1);
                        obj.setFechaDeIngreso(fechaDeIngreso1);
                        obj.setSalario(salario1);

        	            //llamar al servicio para utilizar el metodo de modificación
        	            servicio.modificaEmpleado(obj);
        	            request.getRequestDispatcher("gestionempleado?menu=Empleado&accion=Listar").forward(request, response);
        	            break;
        			case "Eliminar":
        				codi=Integer.parseInt(request.getParameter("id"));
        				servicio.deleteEmpleado(codi);
        				request.getRequestDispatcher("gestionempleado?menu=Empleado&accion=Listar").forward(request, response);
        				
        				break;
                    
                }
            }
        } catch (Exception e) {
            // En caso de error, redirigimos a una página de error
            e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}

