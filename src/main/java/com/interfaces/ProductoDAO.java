package com.interfaces;
import java.util.ArrayList;

import javax.servlet.http.HttpServletResponse;

import com.entidad.Producto;



public interface ProductoDAO {

	public int registrarProducto(Producto pro);
	
	
	public int actualizarProducto(Producto pro);
	public int eliminarProducto(int codPro);
	
	Producto buscarProductoPorCodigo(int codPro);
	
	ArrayList<Producto>listadoproducto();
	ArrayList<Producto>listadoLigaInglesa();
	ArrayList<Producto>listadoLigaItaliana();
	ArrayList<Producto>listadoLigaEspana();
	ArrayList<Producto>listadoLigaAlemania();
	ArrayList<Producto>listadoPaises();
	ArrayList<Producto>listadoEuropa();
	ArrayList<Producto>listadoLigaArgentina();
	ArrayList<Producto>listadoLigaBrasil();


	public void listarImg(int id, HttpServletResponse response);
}
