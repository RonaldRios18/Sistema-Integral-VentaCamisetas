package com.entidad;

import java.util.Date;

public class Empleado {

	private int codEmplea;
	private String nombre;
	private String apellido;
	private String cargo;
	private String genero;
	private String departamento;
	private String fechaDeIngreso;
	private Double salario;
	
	

	public Empleado() {
	}

	public int getCodEmplea() {
		return codEmplea;
	}

	public void setCodEmplea(int codEmplea) {
		this.codEmplea = codEmplea;
	}

	public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public String getApellido() {
		return apellido;
	}

	public void setApellido(String apellido) {
		this.apellido = apellido;
	}

	public String getCargo() {
		return cargo;
	}

	public void setCargo(String cargo) {
		this.cargo = cargo;
	}

	public String getGenero() {
		return genero;
	}

	public void setGenero(String genero) {
		this.genero = genero;
	}

	public String getDepartamento() {
		return departamento;
	}

	public void setDepartamento(String departamento) {
		this.departamento = departamento;
	}

	public String getFechaDeIngreso() {
		return fechaDeIngreso;
	}

	public void setFechaDeIngreso(String fechaDeIngreso) {
		this.fechaDeIngreso = fechaDeIngreso;
	}

	public Double getSalario() {
		return salario;
	}

	public void setSalario(Double salario) {
		this.salario = salario;
	}
	
	
	
	
}
