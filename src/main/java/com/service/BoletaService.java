package com.service;

import java.util.ArrayList;

import com.entidad.BoletaVenta;
import com.entidad.Cliente;
import com.entidad.DetalleBoleta;
import com.entidad.Producto;
import com.fabrica.DAOFactory;
import com.interfaces.BoletaDAO;
import com.interfaces.ClienteDAO;
import com.interfaces.ProductoDAO;


public class BoletaService {
	private DAOFactory mifabrica=
	         DAOFactory.getDAOFactory(1);//Mysql
	
	private ClienteDAO objClie=mifabrica.getClienteDAO();
	private ProductoDAO objP=mifabrica.getProductoDAO();
	private BoletaDAO objB=mifabrica.getBoletaDAO();
	
	//Metodos para listar los clientes
	public ArrayList<Cliente>listaClientes(){
		return objClie.listadoCliente();
	}
		
	//Metodo para listar los productos
	ArrayList<Producto> listaProductos(){
		return objP.listadoproducto();
	}
	
	
	//Metodo para registrar la boleta y su detalle
	
public	int registraBoleta(BoletaVenta bol, ArrayList<DetalleBoleta> lista) {
		return objB.grabarBoleta(bol, lista);
	}
	
	
	
	
}
