package com.service;

import com.entidad.Producto;
import com.interfaces.ProductoDAO;
import com.fabrica.*;
import java.util.ArrayList;


public class ProductoService {

	private DAOFactory mifabrica = DAOFactory.getDAOFactory(1);
	private ProductoDAO objProd =mifabrica.getProductoDAO(); 
	
	
	public int insertaProducto(Producto pro) {
		return objProd.registrarProducto(pro);
	}
	
	
	public int modificaProducto(Producto pro) {
		return objProd.actualizarProducto(pro);
		
	}
	
	
	public int deleteProducto(int codPro) {
		return objProd.eliminarProducto(codPro);
	}
	
	public Producto buscarProductoXCodigo(int codPro) {
		
		return objProd.buscarProductoPorCodigo(codPro);
		
	}
	
	
	public ArrayList<Producto>listaProducto(){
		
		return objProd.listadoproducto();
		
	}
	

	public ArrayList<Producto>listadoLigaInglesa(){
		return objProd.listadoLigaInglesa();
	}
	public ArrayList<Producto>listadoLigaItaliana(){
		return objProd.listadoLigaItaliana();
	}
	public ArrayList<Producto>listadoLigaEspana(){
		return objProd.listadoLigaEspana();
	}
	 public  ArrayList<Producto>listadoLigaAlemania(){
		 return objProd.listadoLigaAlemania();
	 }
	public ArrayList<Producto>listadoPaises(){
		return objProd.listadoPaises();
	}
     public	ArrayList<Producto>listadoEuropa(){
    	 return objProd.listadoEuropa();
     }
	public ArrayList<Producto>listadoLigaArgentina(){
		return objProd.listadoLigaArgentina();
	}
	public ArrayList<Producto>listadoLigaBrasil(){
		return objProd.listadoLigaBrasil();
	}
	
}
