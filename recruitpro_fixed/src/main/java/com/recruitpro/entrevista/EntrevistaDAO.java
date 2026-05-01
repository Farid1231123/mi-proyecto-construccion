package com.recruitpro.entrevista;

import java.util.List;

public interface EntrevistaDAO {
    List<Entrevista> listar();
    void crear(Entrevista entrevista, int idPostulante, int idConvocatoria);
    void registrarResultado(int id, String resultado, String observaciones);
    void cancelar(int id);
}
