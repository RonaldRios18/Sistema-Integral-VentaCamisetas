package com.interfaces;

import com.entidad.Cliente;
import java.util.ArrayList;


public interface ClienteDAO {

	public int registrarCliente(Cliente codclie);
	public int actualizarCliente(Cliente codclie);
	public int eliminarCliente(int codclie);
    Cliente buscarClientexCodigo(int codClie);
	ArrayList<Cliente>listadoCliente();
	
}
