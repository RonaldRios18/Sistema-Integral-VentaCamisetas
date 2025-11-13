package com.dao;

import com.entidad.Empleado;
import com.interfaces.EmpleadoDAO;
import com.util.MySQLConexion;

import java.sql.Connection;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

	public class MySQLEmpleadoDAO implements  EmpleadoDAO{

		@Override
		public int registrarEmpleado(Empleado emple) {
			int s = -1;
	        // Declarando un objeto de conexión
	        Connection cone = null;
	        // Declarar un objeto para CallableStatement (para procedimiento almacenado)
	        CallableStatement cstm = null;

	        try {
	            // 1. Obtener la conexión
	            cone = MySQLConexion.miConexion();
	            // 2. Preparar la estructura de cstm (procedimiento almacenado)
	            cstm = cone.prepareCall("{call SP_REGISTRAR_EMPLEADO(null,?, ?, ?, ?, ?, ?, ?)}");

	            // Asignar los parámetros al procedimiento almacenado
	            cstm.setString(1, emple.getNombre());
	            cstm.setString(2, emple.getApellido());
	            cstm.setString(3, emple.getCargo());
	            cstm.setString(4, emple.getGenero());
	            cstm.setString(5, emple.getDepartamento());
	            cstm.setString(6, emple.getFechaDeIngreso());
	            //cstm.setDate(6, java.sql.Date.valueOf(emple.getFechaDeIngreso())); // Asegurarse de que la fecha esté en formato 'yyyy-mm-dd'
	            cstm.setDouble(7, emple.getSalario());


	            // Ejecutar la actualización
	            s = cstm.executeUpdate();
	        } catch (Exception e) {
	            e.printStackTrace();
	        } finally {
	            try {
	                if (cone != null) cone.close();
	                if (cstm != null) cstm.close();
	            } catch (Exception e2) {
	                e2.printStackTrace();
	            }
	        }
	        return s;
		}
		

		@Override
		public int actualizarEmpleado(Empleado emple) {
			 int s = -1;
			    // Declarando un objeto de conexión
			    Connection cone = null;
			    // Declarar un objeto para CallableStatement (procedimiento almacenado)
			    CallableStatement cstm = null;

			    try {
			        // 1. Obtener la conexión
			        cone = MySQLConexion.miConexion();
			        
			        // 2. Preparar la estructura de cstm con el nombre del procedimiento almacenado
			        cstm = cone.prepareCall("{call SP_ACTUALIZAR_EMPLEADO(?, ?, ?, ?, ?, ?, ?, ?)}");

		            // Asignar los parámetros al procedimiento almacenado
		            cstm.setInt(1, emple.getCodEmplea());
		            cstm.setString(2, emple.getNombre());
		            cstm.setString(3, emple.getApellido());
		            cstm.setString(4, emple.getCargo());
		            cstm.setString(5, emple.getGenero());
		            cstm.setString(6, emple.getDepartamento());
		            cstm.setString(7, emple.getFechaDeIngreso());
		            cstm.setDouble(8, emple.getSalario());
			        
			        // Visualizar lo que tiene cstm (útil para depuración)
			        System.out.println("====>☺. " + cstm);

			        // 4. Ejecutar el procedimiento y obtener el resultado
			        s = cstm.executeUpdate();
			    } catch (Exception e) {
			        e.printStackTrace(); // Mostrar error si ocurre
			    } finally {
			        // Cerrar la conexión y el statement en el bloque finally para asegurar su cierre
			        try {
			            if (cone != null) cone.close();
			            if (cstm != null) cstm.close();
			        } catch (Exception e2) {
			            e2.printStackTrace(); // Mostrar error si ocurre al cerrar recursos
			        }
			    }
			    return s;
		}



		@Override
		public Empleado buscarEmpleadoPorCodigo(int codemple) {
			// Declaración de las variables de conexión, CallableStatement y ResultSet
		    Connection cone = null;
		    CallableStatement cstm = null;
		    ResultSet rs = null;
		    Empleado empleado = new Empleado();  // Objeto para retornar

		    try {
		        // Obtener la conexión a la base de datos
		        cone = MySQLConexion.miConexion();

		        // Preparar el llamado al procedimiento almacenado para buscar por código
		        cstm = cone.prepareCall("{call SP_BUSCAR_EMPLEADO_POR_CODIGO(?)}");

		        // Asignar el parámetro al procedimiento
		        cstm.setInt(1, codemple);

		        // Ejecutar la consulta
		        rs = cstm.executeQuery();

		        // Si se encuentra un resultado, asignamos los valores al objeto Empleado
		        if (rs.next()) {
		            // Llenamos el objeto empleado con los datos obtenidos
		            empleado.setCodEmplea(rs.getInt(1));  // Código de empleado
		            empleado.setNombre(rs.getString(2));  // Nombre del empleado
		            empleado.setApellido(rs.getString(3)); // Apellido del empleado
		            empleado.setCargo(rs.getString(4));  // Cargo del empleado
		            empleado.setGenero(rs.getString(5));  // Género del empleado
		            empleado.setDepartamento(rs.getString(6));  // Departamento del empleado
		            empleado.setFechaDeIngreso(rs.getString(7)); // Fecha de ingreso
		            empleado.setSalario(rs.getDouble(8));  // Salario del empleado
		        } else {
		            // Si no se encuentra el empleado, puede retornar un objeto vacío o null
		            empleado = null;
		        }

		    } catch (Exception e) {
		        e.printStackTrace(); // Manejo de excepciones
		    } finally {
		        // Cerrar recursos en el bloque finally para evitar fugas de memoria
		        try {
		            if (cone != null) cone.close();
		            if (cstm != null) cstm.close();
		            if (rs != null) rs.close();
		        } catch (Exception e2) {
		            e2.printStackTrace(); // Manejo de excepciones al cerrar recursos
		        }
		    }

		    // Retornar el objeto empleado, o null si no se encontró
		    return empleado;
		}
		

		@Override
		public ArrayList<Empleado> listadoEmpleados() {
			 // Declarar objetos para la conexión, CallableStatement y ResultSet
		    Connection cone = null;
		    CallableStatement cstm = null;
		    ResultSet rs = null;

		    // Lista temporal para almacenar los empleados
		    ArrayList<Empleado> listaEmpleados = new ArrayList<Empleado>();

		    try {
		        // 1. Obtener la conexión
		        cone = MySQLConexion.miConexion();

		        // 2. Preparar el CallableStatement con el procedimiento almacenado
		        cstm = cone.prepareCall("{call SP_LISTAR_EMPLEADOS()}");

		        // 3. Ejecutar el procedimiento y obtener los resultados
		        rs = cstm.executeQuery();

		        // 4. Recorrer el ResultSet y crear objetos Empleado
		        while (rs.next()) {
		            // Crear un objeto de tipo Empleado
		            Empleado empleado = new Empleado();
		            empleado.setCodEmplea(rs.getInt(1));  // Código de empleado
		            empleado.setNombre(rs.getString(2));  // Nombre del empleado
		            empleado.setApellido(rs.getString(3)); // Apellido del empleado
		            empleado.setCargo(rs.getString(4));  // Cargo del empleado
		            empleado.setGenero(rs.getString(5));  // Género del empleado
		            empleado.setDepartamento(rs.getString(6));  // Departamento del empleado
		            empleado.setFechaDeIngreso(rs.getString(7)); // Fecha de ingreso
		            empleado.setSalario(rs.getDouble(8));  // Salario del empleado

		            // Agregar el empleado a la lista
		            listaEmpleados.add(empleado);
		        }
		    } catch (Exception e) {
		        // Imprimir el stack trace en caso de error
		        e.printStackTrace();
		    } finally {
		        // Cerrar los recursos en el bloque finally
		        try {
		            if (cone != null) cone.close();
		            if (cstm != null) cstm.close();
		            if (rs != null) rs.close();
		        } catch (Exception e2) {
		            e2.printStackTrace();
		        }
		    }

		    // Retornar la lista de empleados
		    return listaEmpleados;
		}


		@Override
		public int eliminarEmpleado(int codemple) {
			int s = -1;
		    // Declarando un objeto de conexión
		    Connection cone = null;
		    // Declarar un objeto para CallableStatement (procedimiento almacenado)
		    CallableStatement cstm = null;

		    try {
		        // 1. Obtener la conexión
		        cone = MySQLConexion.miConexion();
		        
		        // 2. Preparar la estructura de cstm con el nombre del procedimiento almacenado
		        cstm = cone.prepareCall("{call SP_ELIMINAR_EMPLEADO(?)}");
		        
		        // 3. Enviar los parámetros a cstm (lo que obtiene de la memoria)
		        cstm.setInt(1, codemple); // Código del empleado
		       
		        
		        // Visualizar lo que tiene cstm (útil para depuración)
		        System.out.println("====>☺. " + cstm);

		        // 4. Ejecutar el procedimiento y obtener el resultado
		        s = cstm.executeUpdate();
		    } catch (Exception e) {
		        e.printStackTrace(); // Mostrar error si ocurre
		    } finally {
		        // Cerrar la conexión y el statement en el bloque finally para asegurar su cierre
		        try {
		            if (cone != null) cone.close();
		            if (cstm != null) cstm.close();
		        } catch (Exception e2) {
		            e2.printStackTrace(); // Mostrar error si ocurre al cerrar recursos
		        }
		    }
		    return s;
		}
		}

		
	
	
	

