package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.entidad.BoletaVenta;
import com.entidad.DetalleBoleta;
import com.interfaces.BoletaDAO;
import com.util.MySQLConexion;

public class MySQLBoletaDAO implements BoletaDAO {

	@Override
	public int grabarBoleta(BoletaVenta bol, ArrayList<DetalleBoleta> lista) {
		
		int r=-1;
		Connection cone=null;
		PreparedStatement pstmBoleta=null,pstmDetalle=null;
		ResultSet rs=null;
		try {
			//1.conexiòn a BD
			cone=MySQLConexion.miConexion();
			//2.anular commit's de la conexiòn "cn"
			cone.setAutoCommit(false);
			//3.sentencia sql para boleta
			String sqlBoleta="insert into boletaventa values(null,?,?,?,?)";
			//4.crear pstmBoleta y retornar el nùmero que se va a generar
			pstmBoleta=cone.prepareStatement(sqlBoleta,Statement.RETURN_GENERATED_KEYS);
			//5.paràmetros
			pstmBoleta.setInt(1, bol.getCodigoClie());
			pstmBoleta.setInt(2, bol.getCodigoUsuario());
			pstmBoleta.setDouble(3, bol.getTotal());
			pstmBoleta.setDate(4, bol.getFecha());
			//6.ejecutar
			r=pstmBoleta.executeUpdate();
			//7. recuperar el nùmero generado
			 rs=pstmBoleta.getGeneratedKeys();//tabla con una y una columa(celda==>guarda el número en formato entero)
			//8. mover el cursor de rs en la primera fila
			rs.next();
			//9. obtener el valor de la celda
			int numBol=rs.getInt(1);
			// grabar detalle boleta
			//.sentencia sql para detalle
			String sqlDetalle="insert into DETALLEBOLETA values(?,?,?,?)";
			//8.crear bucle para realizar recorrido sobre el arreglo lista 
			for(DetalleBoleta det:lista) {
				//9.crear pstmDetalle
				pstmDetalle=cone.prepareStatement(sqlDetalle);
				//10.paràmetros
				pstmDetalle.setInt(1, numBol);
				pstmDetalle.setInt(2, det.getCodigoProd());
				pstmDetalle.setDouble(3, det.getPrecio());
				pstmDetalle.setInt(4, det.getCantidad());
				//11.ejecutar
				r+=pstmDetalle.executeUpdate();
			}
		 //confirmar todos los insert's
		cone.commit();	
		} catch (Exception e) {
			//anular todos los insert's
			try {
				cone.rollback();
			} catch (SQLException e1) {
				e1.printStackTrace();
			}
			e.printStackTrace();
		} finally {
			try {
				if(pstmDetalle!=null) pstmDetalle.close();
				if(pstmBoleta!=null) pstmBoleta.close();
				if(cone!=null) cone.close();
			} catch (Exception e2) {
				e2.printStackTrace();
			}
		}
		return r;
	}

}
