package com.entidad;

public class Producto {

	int id_P;
	String descripcion;
	double precio;
	String cate,seccion;
	int stockTallaM;
	String urlImagen;
	
	public Producto() {
		super();
	}

	public int getId_P() {
		return id_P;
	}

	public void setId_P(int id_P) {
		this.id_P = id_P;
	}

	public String getDescripcion() {
		return descripcion;
	}

	public void setDescripcion(String descripcion) {
		this.descripcion = descripcion;
	}

	public double getPrecio() {
		return precio;
	}

	public void setPrecio(double precio) {
		this.precio = precio;
	}

	public String getCate() {
		return cate;
	}

	public void setCate(String cate) {
		this.cate = cate;
	}

	public String getSeccion() {
		return seccion;
	}

	public void setSeccion(String seccion) {
		this.seccion = seccion;
	}

	public int getStockTallaM() {
		return stockTallaM;
	}

	public void setStockTallaM(int stockTallaM) {
		this.stockTallaM = stockTallaM;
	}

	public String getUrlImagen() {
		return urlImagen;
	}

	public void setUrlImagen(String urlImagen) {
		this.urlImagen = urlImagen;
	}

}
