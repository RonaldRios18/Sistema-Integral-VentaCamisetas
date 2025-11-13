package com.controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import com.entidad.Usuario;
import com.service.UsuarioService;
/**
 * Servlet implementation class ServletUsuario
 */
@WebServlet("/gestionusuario")
public class ServletUsuario extends HttpServlet {
	private static final long serialVersionUID = 1L;

	Usuario obj=new Usuario();
	UsuarioService servicio=new UsuarioService();
	
	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String l, p;
		String opcion=request.getParameter("accion");
		if(opcion.equalsIgnoreCase("Ingresar")) {
			
			l=request.getParameter("usuario");
			p=request.getParameter("password");
			obj=servicio.Accediendo(l, p);
			//validar el usuario    prveliz
			if(obj.getLog_usu()!=null) {
				request.setAttribute("usuario", obj);
				request.getRequestDispatcher("Principal.jsp").forward(request, response);
				
			}
			else
			{
			request.getRequestDispatcher("Login.jsp").forward(request, response);
			}
			}
		else
		{
			request.getRequestDispatcher("Login.jsp").forward(request, response);	
		}
	}
		
	

}
