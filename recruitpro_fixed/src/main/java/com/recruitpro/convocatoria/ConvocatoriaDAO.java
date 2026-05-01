package com.recruitpro.convocatoria;

import java.util.List;

public interface ConvocatoriaDAO {
    List<Convocatoria> listar();
    void crear(Convocatoria convocatoria, int idCategoria);
    void eliminar(int id);
    Convocatoria obtenerPorId(int id);
}
