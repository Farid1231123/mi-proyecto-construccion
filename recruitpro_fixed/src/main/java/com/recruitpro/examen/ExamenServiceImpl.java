package com.recruitpro.examen;

import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class ExamenServiceImpl implements ExamenService {

    private final ExamenDAO examenDAO;

    public ExamenServiceImpl(ExamenDAO examenDAO) {
        this.examenDAO = examenDAO;
    }

    @Override
    public List<Examen> listar() {
        return examenDAO.listar();
    }

    @Override
    public List<Examen> listarPorTipo(String tipo) {
        return examenDAO.listarPorTipo(tipo);
    }

    @Override
    public void crear(Examen examen, int idPostulante) {
        examenDAO.crear(examen, idPostulante);
    }

    @Override
    public void actualizar(Examen examen) {
        examenDAO.actualizar(examen);
    }
}
