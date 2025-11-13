package com.fabrica;

import com.dao.*;

import com.interfaces.*;


public class MySqlDAOFactory extends DAOFactory {

    @Override
    public EmpleadoDAO getEmpleadoDAO() {
        // Devolver una instancia de MySQLEmpleadoDAO
        return new MySQLEmpleadoDAO(); // Instancia de la clase que implementa InterfaceEmpleadoDAO
    }

	@Override
	public ClienteDAO getClienteDAO() {
		// TODO Auto-generated method stub
		return new MySQLClienteDAO();
	}

	@Override
	public ProductoDAO getProductoDAO() {
		// TODO Auto-generated method stub
		return new MySQLProductoDAO();
	}

	@Override
	public UsuarioDAO getUsuarioDAO() {
		// TODO Auto-generated method stub
		return new MySqlUsuarioDAO();
	}

	@Override
	public BoletaDAO getBoletaDAO() {
		// TODO Auto-generated method stub
		return new MySQLBoletaDAO();
	}
}
