package com.controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.entidad.Cliente;
import com.service.ClienteService;

import java.util.ArrayList;



/**
 *
 * Servlet implementation class ServletCliente
 */
@WebServlet("/gestioncliente")
public class ServletCliente extends HttpServlet {
	private static final long serialVersionUID = 1L;
	//Declarando 2 obbjetos globales 
	Cliente obj= new Cliente();
	ClienteService servicio = new ClienteService(); 
	int codi;
	
	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//Delcarando 2 variables
		String miaccion=request.getParameter("accion");
		String mimenu=request.getParameter("menu");
		//uso del try
		try {
	
		if(mimenu.equalsIgnoreCase("Cliente")) {
		switch(miaccion) {
		case "Listar":
		ArrayList<Cliente>lista=servicio.listaCliente();
		request.setAttribute("datoscliente", lista);
		request.getRequestDispatcher("MantCliente.jsp").forward(request, response);
		break;
		
		case "Agregar":
            // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
            int dni=  Integer.parseInt(request.getParameter("dni"));
			String apellido = request.getParameter("apellido");
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            int telefono = Integer.parseInt(request.getParameter("numcel"));
            String sexo = request.getParameter("sexo");
          

            // Asignamos los valores al objeto
            obj.setDniCli(dni);
            obj.setApellidoCli(apellido);
            obj.setNomClie(nombre);
            obj.setCorreoClie(correo);
            obj.setNumClie(telefono);
            obj.setSexo(sexo);
       

            // Insertamos el nuevo empleado
            servicio.insertaCliente(obj);
            // Redirigimos al listado de empleados después de insertar
            request.getRequestDispatcher("gestioncliente?menu=Cliente&accion=Listar").forward(request, response);
		break;
		
		case "AgregarPago":
            // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
            int dni2=  Integer.parseInt(request.getParameter("dni"));
			String apellido2 = request.getParameter("apellido");
            String nombre2 = request.getParameter("nombre");
            String correo2 = request.getParameter("correo");
            int telefono2 = Integer.parseInt(request.getParameter("numcel"));
            String sexo2 = request.getParameter("sexo");
          

            // Asignamos los valores al objeto
            obj.setDniCli(dni2);
            obj.setApellidoCli(apellido2);
            obj.setNomClie(nombre2);
            obj.setCorreoClie(correo2);
            obj.setNumClie(telefono2);
            obj.setSexo(sexo2);
       

            // Insertamos el nuevo empleado
            servicio.insertaCliente(obj);
            // Redirigimos al listado de empleados después de insertar
            request.getRequestDispatcher("paginaProducto.jsp").forward(request, response);
		break;
		
		   case "Editar":
               // Obtener el código del empleado a editar
               codi = Integer.parseInt(request.getParameter("id"));
               // Buscar el empleado por su código
      obj = servicio.buscarClientePorCodigo(codi);
               // Establecer el empleado a editar en el request
               request.setAttribute("micliente", obj);

               // Obtener la lista completa de empleados
               lista = servicio.listaCliente();
               // Pasar la lista de empleados al JSP
               request.setAttribute("datoscliente", lista);

               // Redirigir a la página de mantenimiento con el formulario de edición
               request.getRequestDispatcher("MantCliente.jsp").forward(request, response);
               break;
               
		   case "Actualizar":  
	            // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
	            int dni1=  Integer.parseInt(request.getParameter("dni"));
				String apellido1 = request.getParameter("apellido");
	            String nombre1 = request.getParameter("nombre");
	            String correo1 = request.getParameter("correo");
	            int telefono1 = Integer.parseInt(request.getParameter("numcel"));
	            String sexo1 = request.getParameter("sexo");
	          

	            // Asignamos los valores al objeto
	            obj.setCodCli(codi);
	            obj.setDniCli(dni1);
	            obj.setApellidoCli(apellido1);
	            obj.setNomClie(nombre1);
	            obj.setCorreoClie(correo1);
	            obj.setNumClie(telefono1);
	            obj.setSexo(sexo1);
	            //llamar al servicio para utilizar el metodo de modificación
	            servicio.modificaCliente(obj);
	            request.getRequestDispatcher("gestioncliente?menu=Cliente&accion=Listar").forward(request, response);
	            break;
			case "Eliminar":
				codi=Integer.parseInt(request.getParameter("id"));
				servicio.deleteCliente(codi);
				request.getRequestDispatcher("gestioncliente?menu=Cliente&accion=Listar").forward(request, response);
				
				break;
		}
		}
			
		} catch (Exception e) {
	        e.printStackTrace();
            request.getRequestDispatcher("error.jsp").forward(request, response);
		}
		
		
		
	}

}

