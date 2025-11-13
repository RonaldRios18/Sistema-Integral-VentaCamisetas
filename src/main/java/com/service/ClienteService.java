package com.service;


import com.fabrica.*;
import com.interfaces.ClienteDAO;

import java.util.ArrayList;

import com.entidad.Cliente;

public class ClienteService {
	private DAOFactory mifabrica= DAOFactory.getDAOFactory(1);

//Delcarar un objeto para cliente DAO
	private ClienteDAO objClie=mifabrica.getClienteDAO();
//Metodos para invocar desde el controlador servlet
	
	public int insertaCliente(Cliente clie) {
	return objClie.registrarCliente(clie);	
	}
	public int modificaCliente(Cliente clie) {
		return objClie.actualizarCliente(clie);
	}
	public int deleteCliente(int clie) {
		return objClie.eliminarCliente(clie);
	}
	public Cliente buscarClientePorCodigo(int codClie) {
		return objClie.buscarClientexCodigo(codClie);
	}
	public ArrayList<Cliente>listaCliente(){
		return objClie.listadoCliente();
	}
}
