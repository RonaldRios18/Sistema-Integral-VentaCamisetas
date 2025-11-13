package com.dao;
import java.util.ArrayList;

import com.entidad.Cliente;
import com.interfaces.ClienteDAO;
import com.util.MySQLConexion;
import com.mysql.cj.MysqlConnection;

import java.sql.Connection;
import java.sql.CallableStatement;
import java.sql.ResultSet; //listar (select)
import java.util.ArrayList;//listar

public class MySQLClienteDAO implements ClienteDAO {

	public int registrarCliente(Cliente clie) {
		int s=-1;
		//declarando un objeto de conexion
		Connection cone=null;
		//Declarar un objeto para cstm (p.a.)
		CallableStatement cstm=null;//crud p.a.
		//uso de try
		try {
			//1 obtener la conexion
			cone=MySQLConexion.miConexion();
			//2 preparar la estructura de cstm
			cstm=cone.prepareCall("{call SP_REGISTRAR_CLIENTE(null,?,?,?,?,?,?)}");
			//3 enviar a cstm lo que obtiene de la memoria
			cstm.setInt(1, clie.getDniCli());
			cstm.setString(2, clie.getApellidoCli());
			cstm.setString(3, clie.getNomClie());
			cstm.setString(4, clie.getCorreoClie());
			cstm.setInt(5, clie.getNumClie());
			cstm.setString(6, clie.getSexo());
			//visualizando lo que tiene cstm
			System.out.println("====>☺."+cstm);
			//4 ejecutando cstm
			s=cstm.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		//finalizando el proceso
		   finally {
			   try { 
				   if(cone!=null) cone.close();
				   if(cstm!=null) cstm.close();
			} catch (Exception e2) {
			    e2.printStackTrace();
			}
		   }
		
		return s;
	}

	@Override
	public int actualizarCliente(Cliente clie) {
		int s=-1;
		//declarando un objeto de conexion
		Connection cone=null;
		//Declarar un objeto para cstm (p.a.)
		CallableStatement cstm=null;//crud p.a.
		//uso de try
		try {
			//1 obtener la conexion
			cone=MySQLConexion.miConexion();
			//2 preparar la estructura de cstm
			cstm=cone.prepareCall("{call SP_ACTUALIZAR_CLIENTE(?,?,?,?,?,?,?)}");
			//3 enviar a cstm lo que obtiene de la memoria
			cstm.setInt(1, clie.getCodCli());
			cstm.setInt(2, clie.getDniCli());
			cstm.setString(3, clie.getApellidoCli());
			cstm.setString(4, clie.getNomClie());
			cstm.setString(5, clie.getCorreoClie());
			cstm.setInt(6, clie.getNumClie());
			cstm.setString(7, clie.getSexo());
			//visualizando lo que tiene cstm
			System.out.println("====>☺."+cstm);
			//4 ejecutando cstm
			s=cstm.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		//finalizando el proceso
		   finally {
			   try { 
				   if(cone!=null) cone.close();
				   if(cstm!=null) cstm.close();
			} catch (Exception e2) {
			    e2.printStackTrace();
			}
		   }
		
		return s;
	}

	@Override
	public int eliminarCliente(int codclie) {
		int s=-1;
		//declarando un objeto de conexion
		Connection cone=null;
		//Declarar un objeto para cstm (p.a.)
		CallableStatement cstm=null;//crud p.a.
		//uso de try
		try {
			//1 obtener la conexion
			cone=MySQLConexion.miConexion();
			//2 preparar la estructura de cstm
			cstm=cone.prepareCall("{call SP_ELIMINAR_CLIENTE(?)}");
			//3 enviar a cstm lo que obtiene de la memoria
			cstm.setInt(1, codclie);
			//visualizando lo que tiene cstm
			System.out.println("====>☺."+cstm);
			//4 ejecutando cstm
			s=cstm.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		//finalizando el proceso
		   finally {
			   try { 
				   if(cone!=null) cone.close();
				   if(cstm!=null) cstm.close();
			} catch (Exception e2) {
			    e2.printStackTrace();
			}
		   }
		
		return s;
	}

	@Override
	public Cliente buscarClientexCodigo(int codClie) {
		// Declaración de las variables de conexión, CallableStatement y ResultSet
	    Connection cone = null;
	    CallableStatement cstm = null;
	    ResultSet rs = null;
	    Cliente cliente = new Cliente();  // Objeto para retornar

	    try {
	        // Obtener la conexión a la base de datos
	        cone = MySQLConexion.miConexion();

	        // Preparar el llamado al procedimiento almacenado para buscar por código
	        cstm = cone.prepareCall("{call SP_BUSCAR_CLIENTE_POR_CODIGO(?)}");

	        // Asignar el parámetro al procedimiento
	        cstm.setInt(1, codClie);

	        // Ejecutar la consulta
	        rs = cstm.executeQuery();

	        // Si se encuentra un resultado, asignamos los valores al objeto Empleado
	        if (rs.next()) {
	            // Llenamos el objeto empleado con los datos obtenidos
	            cliente.setCodCli(rs.getInt(1));
	            cliente.setDniCli(rs.getInt(2));
	            cliente.setApellidoCli(rs.getString(3));
	            cliente.setNomClie(rs.getString(4));
	        	cliente.setCorreoClie(rs.getString(5));
	        	cliente.setNumClie(rs.getInt(6));
	        	cliente.setSexo(rs.getString(7));
	        	
	 
	        } else {
	            // Si no se encuentra el empleado, puede retornar un objeto vacío o null
	            cliente = null;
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
	    return cliente;
	}

	@Override
	public ArrayList<Cliente> listadoCliente() {
		//declarar un objeto para la conexion
				Connection cone=null;
				//Declarar un objeto para p.a.
				CallableStatement cstm=null;
				//Declarar un objeto para manipular los
				//los registros
				ResultSet rs=null;
				//declarar un objeto temporal de la memoria
				ArrayList<Cliente>listameclie=new ArrayList<Cliente>();
				//uso de try
				try {
					//invocar la conexion
					cone=MySQLConexion.miConexion();
					//preparar el cstm
					cstm=cone.prepareCall("{call SP_LISTAR_CLIENTE()}");
					//	ID_CLIENTE	DNI	NOMBRES	APELLIDOS	DIRECCION	NROCELULAR	CORREO
					// cstm= 1	40138129	ROEL	VELIZ COLQUI	AV. LAS LOMAS # 1245	954928720	ROELVELIZ123@GMAIL.COM
					//ID_CLIENTE	DNI	NOMBRES	APELLIDOS	DIRECCION	NROCELULAR	CORREO
					//1	40138129	ROEL	VELIZ COLQUI	AV. LAS LOMAS # 1245	954928720	ROELVELIZ123@GMAIL.COM
					//2	30303030	Pepelucho	Nos quiere mucho	no lo sabemos # 5421	966666666	pepeluchonadiemequiere@gmail.com
					//enviar los datos a rs, de cstm
					rs=cstm.executeQuery();
					//1	40138129	ROEL	VELIZ COLQUI	AV. LAS LOMAS # 1245	954928720	ROELVELIZ123@GMAIL.COM
					//2	30303030	Pepelucho	Nos quiere mucho	no lo sabemos # 5421	966666666	pepeluchonadie
					//haciendo el recorrido de rs
					while(rs.next()) {
						//declarar y crear un objeto de tipo cliente
						Cliente cli=new Cliente();
						cli.setCodCli(rs.getInt(1));
						cli.setDniCli(rs.getInt(2));
						cli.setApellidoCli(rs.getString(3));
						cli.setNomClie(rs.getString(4));
						cli.setCorreoClie(rs.getString(5));
						cli.setNumClie(rs.getInt(6));
						cli.setSexo(rs.getString(7));
						//Enviando los datos del objeto cli a listameClie
						listameclie.add(cli);
					}
				} catch (Exception e) {
				e.printStackTrace();
				}
				
				finally {
					try {
						if(cone!=null)cone.close();
						if(cstm!=null)cstm.close();
						if(rs!=null) rs.close();
					} catch (Exception e2) {
		               e2.printStackTrace();
					}
				}
				
				return listameclie;
	}

}
