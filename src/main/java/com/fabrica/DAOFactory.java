package com.fabrica;


import com.interfaces.*;


public abstract class DAOFactory {

    // Los posibles orígenes de datos
    public static final int MYSQL = 1;
    public static final int SQLSERVER = 2;
    public static final int ORACLE = 3;
    public static final int DB2 = 4;
    public static final int XML = 5;

    // Existirá un método get
    // por cada DAO que exista en el sistema
    // En este caso, estamos trabajando con Empleado

    public abstract EmpleadoDAO getEmpleadoDAO(); // Método para obtener el DAO de Empleado
	public abstract ClienteDAO getClienteDAO();
	public abstract ProductoDAO getProductoDAO();
	 public abstract BoletaDAO getBoletaDAO();
	
	public abstract UsuarioDAO getUsuarioDAO();
    // Método estático que devuelve la fábrica correcta según el origen de datos
    public static DAOFactory getDAOFactory(int opcion) {
        switch (opcion) {
            case MYSQL:
                return new MySqlDAOFactory(); // Fábrica para MySQL
            case SQLSERVER:
                // return new SQLServerDAOFactory(); // Fábrica para SQLServer
            case ORACLE:
                // return new OracleDAOFactory(); // Fábrica para Oracle
            case DB2:
                // return new Db2DAOFactory(); // Fábrica para DB2
            case XML:
                // return new XmlDAOFactory(); // Fábrica para XML
            default:
                return null;
        }
    }




}

