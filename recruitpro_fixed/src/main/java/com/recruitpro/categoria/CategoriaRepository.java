package com.recruitpro.categoria;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

@Repository
public class CategoriaRepository implements CategoriaDAO {

    private final JdbcTemplate jdbcTemplate;

    public CategoriaRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Categoria> categoriaRowMapper = (rs, rowNum) ->
        new Categoria(
            rs.getInt("id"),
            rs.getString("nombre")
        );

    @Override
    public List<Categoria> listar() {
        String sql = "SELECT id, nombre FROM categoria ORDER BY nombre";
        return jdbcTemplate.query(sql, categoriaRowMapper);
    }

    @Override
    public void crear(Categoria categoria) {
        String sql = "INSERT INTO categoria (nombre) VALUES (?)";
        jdbcTemplate.update(sql, categoria.getNombre());
    }

    @Override
    public void eliminar(int id) {
        String sql = "DELETE FROM categoria WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }

    @Override
    public void actualizar(Categoria categoria) {
        String sql = "UPDATE categoria SET nombre = ? WHERE id = ?";
        jdbcTemplate.update(sql, categoria.getNombre(), categoria.getId());
    }

    @Override
    public Categoria obtenerPorId(int id) {
        String sql = "SELECT id, nombre FROM categoria WHERE id = ?";
        return jdbcTemplate.queryForObject(sql, categoriaRowMapper, id);
    }
}
