package com.interfaces;

import java.util.ArrayList;

import com.entidad.Empleado;

public interface EmpleadoDAO {

    // Métodos CRUD
 public   int registrarEmpleado(Empleado emple);
 public   int actualizarEmpleado(Empleado emple);
 public   int eliminarEmpleado(int codemple);
 Empleado buscarEmpleadoPorCodigo(int codemple); // Cambio de "Cliente" por "Empleado"
    ArrayList<Empleado> listadoEmpleados();
}
