package com.controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.service.ProductoService;
import com.entidad.Producto;
import java.util.ArrayList;


/**
 * Servlet implementation class ServletProducto
 */
@WebServlet("/gestionproducto")
public class ServletProducto extends HttpServlet {
	private static final long serialVersionUID = 1L;
//Declarando 2 objetos 
	Producto obj = new Producto();
	
	ProductoService servicio = new ProductoService();
	
	int codi;
	
	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//Declarando 2 variables
	String miaccion= request.getParameter("accion");
	String mimenu = request.getParameter("menu");
		
	try {
		if(mimenu.equalsIgnoreCase("Principal"))
		request.getRequestDispatcher("Principal.jsp").forward(request, response);
		
		//determinar el menu cliente
		if(mimenu.equalsIgnoreCase("Producto")) {
		switch(miaccion) {
		case "Listar":
			ArrayList<Producto>lista=servicio.listaProducto();
			request.setAttribute("datosproducto", lista);
			request.getRequestDispatcher("MantProducto.jsp").forward(request, response);
			break;
		
		case "Agregar":
            // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
            String descrip= request.getParameter("descripcion");
            double precio= Double.parseDouble(request.getParameter("precio"));
            String cate= request.getParameter("categoria");
            String seccion= request.getParameter("seccion");
            int stocktallaM= Integer.parseInt(request.getParameter("stocktallaM"));
            String urlImag= request.getParameter("urlimagen");
           
          obj.setDescripcion(descrip);
          obj.setPrecio(precio);
          obj.setCate(cate);
          obj.setSeccion(seccion);
          obj.setStockTallaM(stocktallaM);
          obj.setUrlImagen(urlImag);

       

            // Insertamos el nuevo empleado
            servicio.insertaProducto(obj);
            // Redirigimos al listado de empleados después de insertar
            request.getRequestDispatcher("gestionproducto?menu=Producto&accion=Listar").forward(request, response);
		break;
		 case "Editar":
             // Obtener el código del empleado a editar
             codi = Integer.parseInt(request.getParameter("id"));
             // Buscar el empleado por su código
    obj = servicio.buscarProductoXCodigo(codi);
             // Establecer el empleado a editar en el request
             request.setAttribute("miproducto", obj);

             // Obtener la lista completa de empleados
             lista = servicio.listaProducto();
             // Pasar la lista de empleados al JSP
             request.setAttribute("datosproducto", lista);

             // Redirigir a la página de mantenimiento con el formulario de edición
             request.getRequestDispatcher("MantProducto.jsp").forward(request, response);
             break;
             
             
             
             
		  case "Actualizar":  
	            // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
	            
			  
		       // Obtenemos los parámetros del formulario y los asignamos al objeto empleado
			  String descrip1= request.getParameter("descripcion");
	            double precio1= Double.parseDouble(request.getParameter("precio"));
	            String cate1= request.getParameter("categoria");
	            String seccion1= request.getParameter("seccion");
	            int stocktallaM1= Integer.parseInt(request.getParameter("stocktallaM"));
	            String urlImag1= request.getParameter("urlimagen");
	            
	            
	            
	            obj.setId_P(codi); 
	          obj.setDescripcion(descrip1);
	          obj.setPrecio(precio1);
	          obj.setCate(cate1);
	          obj.setSeccion(seccion1);
	          obj.setStockTallaM(stocktallaM1);
	          obj.setUrlImagen(urlImag1);
	          
	            //llamar al servicio para utilizar el metodo de modificación
	            servicio.modificaProducto(obj);
	            request.getRequestDispatcher("gestionproducto?menu=Producto&accion=Listar").forward(request, response);
	            break;
			case "Eliminar":
				codi=Integer.parseInt(request.getParameter("id"));
				servicio.deleteProducto(codi);
				request.getRequestDispatcher("gestionproducto?menu=Producto&accion=Listar").forward(request, response);
				
				break;
		
		
		}
		}
		if(mimenu.equalsIgnoreCase("Producto")) {
			request.getRequestDispatcher("MantProducto.jsp").forward(request, response);
		}
		
		
	} catch (Exception e) {
		// TODO: handle exception
	}
	
		
	}

}
