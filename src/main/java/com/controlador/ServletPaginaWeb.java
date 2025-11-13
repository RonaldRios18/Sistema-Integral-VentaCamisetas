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
 * Servlet implementation class ServletPaginaWeb
 */
@WebServlet("/datosproducto")
public class ServletPaginaWeb extends HttpServlet {
	private static final long serialVersionUID = 1L;
	//Declarando 2 objetos 
		Producto obj = new Producto();
		
		ProductoService servicio = new ProductoService();
ArrayList<Producto> productos = new ArrayList<>();




		
	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//Declarando 2 variables
		String miaccion= request.getParameter("accion");
		String mimenu = request.getParameter("menu");
	
		

		
		
		
		try {
			if(mimenu.equalsIgnoreCase("paginaProducto"))
				request.getRequestDispatcher("paginaProducto.jsp").forward(request, response);
			
			 
			/**Listado de productos  Seccion Sudamerica */
			if (mimenu.equalsIgnoreCase("Sudamerica")) {
					switch(miaccion) {
					case "Listar":
					ArrayList<Producto>paises= servicio.listadoPaises();
						request.setAttribute("pais",paises);
						request.getRequestDispatcher("seccionPaisSudamerica.jsp");	
					break;
					
					
			
					}	
				}
			
			
			/**Listado de productos  Seccion Liga Iinglesa */
			if(mimenu.equalsIgnoreCase("LigaInglesa")) {
			switch(miaccion) {
			case "Listar":
				ArrayList<Producto>miproducto=servicio.listadoLigaInglesa();
				request.setAttribute("producto",miproducto);
					request.getRequestDispatcher("SeccionClubInglaterra.jsp");	
			break;
			
			}
			}
				
			
			
			
			 if (mimenu.equalsIgnoreCase("LigaItalia")) {
				switch(miaccion) {
				case "Listar":
					ArrayList<Producto>clubItalia= servicio.listadoLigaItaliana();
					request.setAttribute("clubitalia",clubItalia);
						request.getRequestDispatcher("SeccionClubItalia.jsp");	
				
				break;
				
				}	
			}
			
			 
			 
			 
			 
			
			 if (mimenu.equalsIgnoreCase("LigaEspana")) {
				switch(miaccion) {
				case "Listar":
					ArrayList<Producto>clubEspana= servicio.listadoLigaEspana();
					request.setAttribute("clubespana",clubEspana);
						request.getRequestDispatcher("SeccionClubEspana.jsp");	
				break;
			
				
				
				
				}	
			}
			 if (mimenu.equalsIgnoreCase("LigaAlemana")) {
				switch(miaccion) {
				case "Listar":
					ArrayList<Producto>clubAlemania= servicio.listadoLigaAlemania();
					request.setAttribute("clubalemania",clubAlemania);
					request.getRequestDispatcher("SeccionClubAlemania.jsp");	
				break;
			
				
			
				
				
				
				}	
			}
			 if (mimenu.equalsIgnoreCase("LigaArgentina")) {
				switch(miaccion) {
				case "Listar":
					ArrayList<Producto>clubArgentina= servicio.listadoLigaArgentina();
					request.setAttribute("clubargentina",clubArgentina);
					request.getRequestDispatcher("SeccionClubArgentina.jsp");		
				break;
					
			
			
				
				
				}	
			}
			
			
			 if (mimenu.equalsIgnoreCase("LigaBrasil")) {
				switch(miaccion) {
				case "Listar":
					ArrayList<Producto>clubBrasil= servicio.listadoLigaBrasil();
					request.setAttribute("clubbrasil",clubBrasil);
					request.getRequestDispatcher("SeccionClubBrasil.jsp");	
				break;
				
				
			
				}	
			}
			
			
			 if (mimenu.equalsIgnoreCase("Europa")) {
				switch(miaccion) {
				case "Listar":
					ArrayList<Producto>paisEuropa= servicio.listadoEuropa();
					request.setAttribute("paiseuropa",paisEuropa);
					request.getRequestDispatcher("seccionPaisEuropa.jsp");	
				break;

			
				}	
			}
			
			
			 
			 
				if(mimenu.equalsIgnoreCase("Pago")) {
					request.getRequestDispatcher("Carrito.jsp").forward(request, response);
				}
			 
			if(mimenu.equalsIgnoreCase("paginaProducto")) {
				request.getRequestDispatcher("paginaProducto.jsp").forward(request, response);
			}
			
			if(mimenu.equalsIgnoreCase("LigaInglesa")) {
				request.getRequestDispatcher("SeccionClubInglaterra.jsp").forward(request, response);
			}
			if(mimenu.equalsIgnoreCase("LigaAlemana")) {
				request.getRequestDispatcher("SeccionClubAlemania.jsp").forward(request, response);
			}
			if(mimenu.equalsIgnoreCase("LigaArgentina")) {
				request.getRequestDispatcher("SeccionClubArgentina.jsp").forward(request, response);
			}
			if(mimenu.equalsIgnoreCase("LigaBrasil")) {
				request.getRequestDispatcher("SeccionClubBrasil.jsp").forward(request, response);
			}
			if(mimenu.equalsIgnoreCase("LigaEspana")) {
				request.getRequestDispatcher("SeccionClubEspana.jsp").forward(request, response);
			}
			if(mimenu.equalsIgnoreCase("LigaItalia")) {
				request.getRequestDispatcher("SeccionClubItalia.jsp").forward(request, response);
			}
			if(mimenu.equalsIgnoreCase("Europa")) {
				request.getRequestDispatcher("seccionPaisEuropa.jsp").forward(request, response);
			}
			if(mimenu.equalsIgnoreCase("Sudamerica")) {
				request.getRequestDispatcher("seccionPaisSudamerica.jsp").forward(request, response);
			}
			
			
			
		} catch (Exception e) {
			// TODO: handle exception
		}
		
		
		
		
		
		}
	

}
