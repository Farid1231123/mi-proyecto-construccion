package com.recruitpro.examen;

import java.util.List;

public interface ExamenService {
    List<Examen> listar();
    List<Examen> listarPorTipo(String tipo);
    void crear(Examen examen, int idPostulante);
    void actualizar(Examen examen);
}
