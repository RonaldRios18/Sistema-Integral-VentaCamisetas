package com.service;

import com.entidad.Empleado;
import com.fabrica.*;
import com.interfaces.EmpleadoDAO;

import java.util.ArrayList;

public class EmpleadoService {
	
	
private DAOFactory miFabrica = DAOFactory.getDAOFactory(1);
	

private EmpleadoDAO objEmple=miFabrica.getEmpleadoDAO();
// Métodos CRUD
public int  insertaEmpleado(Empleado emple) {
	return objEmple.registrarEmpleado(emple);
}
public int modificaEmpleado(Empleado emple) {
	return objEmple.actualizarEmpleado(emple);
}
public int deleteEmpleado(int codemple) {
	return objEmple.eliminarEmpleado(codemple);
}
public Empleado buscarEmpleadoxrCodigo(int codemple) {
	return objEmple.buscarEmpleadoPorCodigo(codemple);
}
public ArrayList<Empleado> listaEmpleados(){
	return objEmple.listadoEmpleados();
}
}
