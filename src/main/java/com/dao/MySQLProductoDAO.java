package com.dao;
import com.entidad.Cliente;
import com.entidad.Producto;
import com.interfaces.ProductoDAO;
import java.util.ArrayList;

import javax.servlet.http.HttpServletResponse;

import com.util.MySQLConexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.sql.CallableStatement;
import java.sql.ResultSet;


public class MySQLProductoDAO implements ProductoDAO  {
	
	
	@Override
	public int registrarProducto(Producto pro) {
		int s=-1;
		Connection cone = null;
		CallableStatement cstm = null;
			
	try {

	cone=MySQLConexion.miConexion();
	cstm= cone.prepareCall("{call  SP_REGISTRAR_PRODUCTO(null,?,?,?,?,?,?)}");
	cstm.setString(1, pro.getDescripcion());
	cstm.setDouble(2, pro.getPrecio());
	cstm.setString(3, pro.getCate());
	cstm.setString(4, pro.getSeccion());
	cstm.setInt(5, pro.getStockTallaM());
	cstm.setString(6, pro.getUrlImagen());
	
	System.out.println("===="+cstm);
	
    s=cstm.executeUpdate();
	} catch (Exception e) {
		e.printStackTrace();
	}	
	   
		finally {

			try {
		    if(cone!=null) cone.close();
			if(cstm!=null) cstm.close();	
					
			} catch (Exception e2) {
				// TODO: handle exception
			}
		}
		
		
	return s;	
	
	}

	@Override
	public int actualizarProducto(Producto pro) {
		int s=-1;
		Connection cone = null;
		CallableStatement cstm = null;
		try {

			cone=MySQLConexion.miConexion();
			cstm= cone.prepareCall("{call  SP_ACTUALIZAR_PRODUCTO(?,?,?,?,?,?,?)}");
			cstm.setInt(1, pro.getId_P());
			cstm.setString(2, pro.getDescripcion());
		    cstm.setDouble(3, pro.getPrecio());
            cstm.setString(4, pro.getCate());
			cstm.setString(5, pro.getSeccion());
			cstm.setInt(6, pro.getStockTallaM());
			cstm.setString(7, pro.getUrlImagen());
			
			System.out.println("===="+cstm);
			
		    s=cstm.executeUpdate();
			
			
			
				
				
			} catch (Exception e) {
				e.printStackTrace();
			}	
			   
		    
				finally {

					try {
				    if(cone!=null) cone.close();
					if(cstm!=null) cstm.close();	
							
					} catch (Exception e2) {
						// TODO: handle exception
					}
				}
				
				
			return s;	
	}

	@Override
	public int eliminarProducto(int codPro) {
		int s=-1;
		Connection cone = null;
		CallableStatement cstm = null;
		try {

			cone=MySQLConexion.miConexion();
			cstm= cone.prepareCall("{call  SP_ELIMINAR_PRODUCTO(?)}");
			cstm.setInt(1, codPro);

			
			System.out.println("===="+cstm);
			
		    s=cstm.executeUpdate();	
				
			} catch (Exception e) {
				e.printStackTrace();
			}	
			   
				finally {

					try {
				    if(cone!=null) cone.close();
					if(cstm!=null) cstm.close();	
							
					} catch (Exception e2) {
						// TODO: handle exception
					}
				}
				
			return s;	
	}

	@Override
	public Producto buscarProductoPorCodigo(int codPro) {
		// Declaración de las variables de conexión, CallableStatement y ResultSet
	    Connection cone = null;
	    CallableStatement cstm = null;
	    ResultSet rs = null;
	    Producto pro = new Producto();  // Objeto para retornar

	    try {
	        // Obtener la conexión a la base de datos
	        cone = MySQLConexion.miConexion();

	        // Preparar el llamado al procedimiento almacenado para buscar por código
	        cstm = cone.prepareCall("{call SP_BUSCAR_PRODUCTO_POR_CODIGO(?)}");

	        // Asignar el parámetro al procedimiento
	        cstm.setInt(1, codPro);

	        // Ejecutar la consulta
	        rs = cstm.executeQuery();

	        // Si se encuentra un resultado, asignamos los valores al objeto Empleado
	        if (rs.next()) {
	            // Llenamos el objeto empleado con los datos obtenidos
	            pro.setId_P(rs.getInt(1));
	            pro.setDescripcion(rs.getString(2));
	            pro.setPrecio(rs.getDouble(3));
	            pro.setCate(rs.getString(4));
	            pro.setSeccion(rs.getString(5));
	            pro.setStockTallaM(rs.getInt(6));
	            pro.setUrlImagen(rs.getString(7));
	        	
	       
	 
	        } else {
	            // Si no se encuentra el empleado, puede retornar un objeto vacío o null
	            pro = null;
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

	    // Retornar el objeto pro, o null si no se encontró
	    return pro;





	}

	@Override
	public ArrayList<Producto> listadoproducto() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameProducto = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{CALL SP_LISTAR_PRODUCTO()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
			
	//enviando los ddatos a listame clie
			listameProducto.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		
		
		return listameProducto;
	}

	
	
	
	
	
	
	@Override
	public void listarImg (int id  ,HttpServletResponse response) {
		String sql = "Select  * from  PRODUCTO where ID_PRODUCTO="+id;
		InputStream input= null;
		OutputStream ouput= null;
		
		
		
		BufferedInputStream buferinput= null;
		BufferedOutputStream buferouput = null;
		
		
	
		
		try {
			Connection cone = null;
			PreparedStatement pstm= null;
			ResultSet rs= null;
			rs=pstm.executeQuery();
			
		
			
			
		ouput= response.getOutputStream();
		cone=MySQLConexion.miConexion();
		
		if(rs.next()) {
			input=rs.getBinaryStream("URL");
			
			
		}
		buferinput= new BufferedInputStream(input);
		buferouput= new BufferedOutputStream(ouput);
		
		//Creamos una variable de tipo entero inicializado en 0
		int i=0;
			while((i=buferinput.read())!=-1) {
				buferouput.write(i);
			}
			
		} catch (Exception e) {
		
		}
		
	}

	@Override
	public ArrayList<Producto> listadoLigaInglesa() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameLigaInglesa = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{CALL PRODUCTOS_CLUBINGLATERRA()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
			
	//enviando los ddatos a listame clie
			listameLigaInglesa.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		
		
		return listameLigaInglesa;
	}

	@Override
	public ArrayList<Producto> listadoLigaItaliana() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameLigaItalia = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{CALL PRODUCTOS_CLUBITALIA()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
			
	//enviando los ddatos a listame clie
			listameLigaItalia.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		
		
		return listameLigaItalia;
	}

	@Override
	public ArrayList<Producto> listadoLigaEspana() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameLigaEspana = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{ Call PRODUCTOS_CLUBESPANA()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
			
	//enviando los ddatos a listame clie
			listameLigaEspana.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		

		
		
		return listameLigaEspana;
	}

	@Override
	public ArrayList<Producto> listadoLigaAlemania() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameLigaAlemania = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{CALL PRODUCTOS_CLUBALEMANIA()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
			
	//enviando los ddatos a listame clie
			listameLigaAlemania.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		

		
		
		return listameLigaAlemania;
	}

	@Override
	public ArrayList<Producto> listadoPaises() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listamePais = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{Call PRODUCTOS_SELECCIONES()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
			
	//enviando los ddatos a listame clie
			listamePais.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		
		
		return listamePais;
	}

	@Override
	public ArrayList<Producto> listadoEuropa() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameProducto = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{call PRODUCTOS_SELECCIONESEUROPA()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
	//enviando los ddatos a listame clie
			listameProducto.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		
		
		return listameProducto;
	

	}

	@Override
	public ArrayList<Producto> listadoLigaArgentina() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameLigaArgentina = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{CALL PRODUCTOS_CLUBARGENTINA()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
			
	//enviando los ddatos a listame clie
			listameLigaArgentina.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		

		
		
		return listameLigaArgentina;
	}

	@Override
	public ArrayList<Producto> listadoLigaBrasil() {
		Connection cone = null;
		CallableStatement cstm= null;
		ResultSet rs= null;
		
	//objeto emporal de memoria
		ArrayList<Producto>listameLigaBrasil = new ArrayList<Producto>();
		
		try {
			
			cone = MySQLConexion.miConexion();
			cstm = cone.prepareCall("{CALL PRODUCTOS_CLUBBRASIL()}");
			//ENVIAR LOS DATOS A RS 
			rs=cstm.executeQuery();
			
		while (rs.next()) {
			Producto prod = new Producto();
			
			
			prod.setId_P(rs.getInt(1));
			prod.setDescripcion(rs.getString(2));
			prod.setPrecio(rs.getDouble(3));
			prod.setCate(rs.getString(4));
			prod.setSeccion(rs.getString(5));
			prod.setStockTallaM(rs.getInt(6));
			prod.setUrlImagen(rs.getString(7));
	//enviando los ddatos a listame clie
			listameLigaBrasil.add(prod);
			
			
		}
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
		finally {
			
			try {
				if(cone!=null)cone.close();
				if(cstm!=null)cstm.close();
				if(rs!=null)rs.close();
				
				
			} catch (Exception e2) {
	
		e2.printStackTrace();
			}
			
			
			
		}
		
		

		
		
		return listameLigaBrasil;
	}

}
