package com.service;

import com.entidad.Usuario;
import com.fabrica.DAOFactory;
import com.interfaces.UsuarioDAO;


public class UsuarioService {

	
	private DAOFactory mifabrica= DAOFactory.getDAOFactory(1);
	
	private UsuarioDAO objU=mifabrica.getUsuarioDAO();
	
	public Usuario Accediendo(String log, String clav ) {
		
		return objU.Acceder(log, clav);
	}
	
	
	
}
