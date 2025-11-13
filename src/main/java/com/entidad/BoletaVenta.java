package com.entidad;

import java.sql.Date;

public class BoletaVenta {
	private int numero;
	private int codigoClie;
	private int codigoUsuario;
	private double total;
	private Date fecha;
	public BoletaVenta() {
		super();
	}
	public int getNumero() {
		return numero;
	}
	public void setNumero(int numero) {
		this.numero = numero;
	}
	public int getCodigoClie() {
		return codigoClie;
	}
	public void setCodigoClie(int codigoClie) {
		this.codigoClie = codigoClie;
	}
	public int getCodigoUsuario() {
		return codigoUsuario;
	}
	public void setCodigoUsuario(int codigoUsuario) {
		this.codigoUsuario = codigoUsuario;
	}
	public double getTotal() {
		return total;
	}
	public void setTotal(double total) {
		this.total = total;
	}
	public Date getFecha() {
		return fecha;
	}
	public void setFecha(Date fecha) {
		this.fecha = fecha;
	}

	
	
	
	
	
	
	
	
}
