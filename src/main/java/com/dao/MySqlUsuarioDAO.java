package com.dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import com.entidad.Usuario;
import com.interfaces.UsuarioDAO;
import com.util.MySQLConexion;


public class MySqlUsuarioDAO implements UsuarioDAO {

	@Override
	public Usuario Acceder(String log, String clav) {
		Connection cone=null;
		CallableStatement cstm=null;
		ResultSet rs=null;
		Usuario us=new Usuario();
  try {
	cone=MySQLConexion.miConexion();
	cstm=cone.prepareCall("{call SP_ACCESO_USUARIO(?,?)}");
	cstm.setString(1, log);
	cstm.setString(2, clav);
	rs=cstm.executeQuery();
	while(rs.next()) {
		us.setCod_usu(rs.getInt(1));
		us.setLog_usu(rs.getString(6));
		us.setPas_usu(rs.getString(7));
		us.setNom_usu(rs.getString(2));
		us.setCorreo_usu(rs.getString(8));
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

	}
}
  
		return us;
	}

}
