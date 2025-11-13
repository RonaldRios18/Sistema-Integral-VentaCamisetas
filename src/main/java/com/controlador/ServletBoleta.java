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
 * Servlet implementation class ServletBoleta
 */
@WebServlet("/gestionboleta")
public class ServletBoleta extends HttpServlet {
	private static final long serialVersionUID = 1L;
    Producto pro= new Producto();
    ProductoService servicio = new ProductoService();
   ArrayList<Producto>listaproducto= new ArrayList<>();

    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletBoleta() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		  String accion= request.getParameter("accion");
		  listaproducto=servicio.listaProducto();
		  
		  
		  switch(accion) {
		  case "ejemplo":  
			  
			  
			  break;
		  
		  default: 
			  request.setAttribute("productos", listaproducto);
		  }
		  
		  
		  
	}

}
