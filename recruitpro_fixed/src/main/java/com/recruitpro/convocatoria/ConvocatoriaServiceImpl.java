package com.recruitpro.convocatoria;

import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class ConvocatoriaServiceImpl implements ConvocatoriaService {

    private final ConvocatoriaDAO convocatoriaDAO;

    public ConvocatoriaServiceImpl(ConvocatoriaDAO convocatoriaDAO) {
        this.convocatoriaDAO = convocatoriaDAO;
    }

    @Override
    public List<Convocatoria> listar() {
        return convocatoriaDAO.listar();
    }

    @Override
    public void crear(Convocatoria convocatoria, int idCategoria) {
        convocatoriaDAO.crear(convocatoria, idCategoria);
    }

    @Override
    public void eliminar(int id) {
        convocatoriaDAO.eliminar(id);
    }

    @Override
    public Convocatoria obtenerPorId(int id) {
        return convocatoriaDAO.obtenerPorId(id);
    }
}
