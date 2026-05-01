package com.recruitpro.postulante;

import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class PostulanteServiceImpl implements PostulanteService {

    private final PostulanteDAO postulanteDAO;

    public PostulanteServiceImpl(PostulanteDAO postulanteDAO) {
        this.postulanteDAO = postulanteDAO;
    }

    @Override
    public List<Postulante> listar() {
        return postulanteDAO.listar();
    }

    @Override
    public void crear(Postulante postulante, int idConvocatoria) {
        postulanteDAO.crear(postulante, idConvocatoria);
    }

    @Override
    public void eliminar(int id) {
        postulanteDAO.eliminar(id);
    }

    @Override
    public Postulante obtenerPorId(int id) {
        return postulanteDAO.obtenerPorId(id);
    }
}
