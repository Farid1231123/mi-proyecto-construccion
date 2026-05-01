package com.recruitpro.categoria;

import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class CategoriaServiceImpl implements CategoriaService {

    private final CategoriaDAO categoriaDAO;

    public CategoriaServiceImpl(CategoriaDAO categoriaDAO) {
        this.categoriaDAO = categoriaDAO;
    }

    @Override
    public List<Categoria> listar() {
        return categoriaDAO.listar();
    }

    @Override
    public void crear(Categoria categoria) {
        categoriaDAO.crear(categoria);
    }

    @Override
    public void eliminar(int id) {
        categoriaDAO.eliminar(id);
    }

    @Override
    public void actualizar(Categoria categoria) {
        categoriaDAO.actualizar(categoria);
    }

    @Override
    public Categoria obtenerPorId(int id) {
        return categoriaDAO.obtenerPorId(id);
    }
}
