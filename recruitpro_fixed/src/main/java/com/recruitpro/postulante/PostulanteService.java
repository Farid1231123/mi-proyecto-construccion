package com.recruitpro.postulante;

import java.util.List;

public interface PostulanteService {
    List<Postulante> listar();
    void crear(Postulante postulante, int idConvocatoria);
    void eliminar(int id);
    Postulante obtenerPorId(int id);
}
