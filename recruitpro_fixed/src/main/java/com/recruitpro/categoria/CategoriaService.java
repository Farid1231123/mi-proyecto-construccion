package com.recruitpro.categoria;

import java.util.List;

public interface CategoriaService {
    List<Categoria> listar();
    void crear(Categoria categoria);
    void eliminar(int id);
    void actualizar(Categoria categoria);
    Categoria obtenerPorId(int id);
}
