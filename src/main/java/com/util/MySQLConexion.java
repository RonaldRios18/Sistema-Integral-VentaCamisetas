package com.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class MySQLConexion {

    public static Connection miConexion() {
        Connection miCone = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("El Driver se cargó correctamente");

            // Asegúrate de tener la URL, usuario y contraseña correctos
            miCone = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/proyecto_sist_gestion", 
                    "root", "");
            System.out.println("La conexión se ejecutó de manera exitosa");

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error al cargar el driver");
            System.out.println("Error en la conexión");
        }

        return miCone;
    }
}
