package com.interfaces;

import java.util.ArrayList;

import com.entidad.BoletaVenta;
import com.entidad.DetalleBoleta;

public interface BoletaDAO {
	int grabarBoleta(BoletaVenta bol, ArrayList<DetalleBoleta> lista);
}
