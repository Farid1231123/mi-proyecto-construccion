package com.recruitpro.entrevista;

import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class EntrevistaServiceImpl implements EntrevistaService {

    private final EntrevistaDAO entrevistaDAO;

    public EntrevistaServiceImpl(EntrevistaDAO entrevistaDAO) {
        this.entrevistaDAO = entrevistaDAO;
    }

    @Override
    public List<Entrevista> listar() {
        return entrevistaDAO.listar();
    }

    @Override
    public void crear(Entrevista entrevista, int idPostulante, int idConvocatoria) {
        entrevistaDAO.crear(entrevista, idPostulante, idConvocatoria);
    }

    @Override
    public void registrarResultado(int id, String resultado, String observaciones) {
        entrevistaDAO.registrarResultado(id, resultado, observaciones);
    }

    @Override
    public void cancelar(int id) {
        entrevistaDAO.cancelar(id);
    }
}
