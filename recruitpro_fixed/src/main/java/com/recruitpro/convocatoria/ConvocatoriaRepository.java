package com.recruitpro.convocatoria;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.recruitpro.categoria.Categoria;

@Repository
public class ConvocatoriaRepository implements ConvocatoriaDAO {

    private final JdbcTemplate jdbcTemplate;

    public ConvocatoriaRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Convocatoria> convocatoriaRowMapper = (rs, rowNum) ->
        new Convocatoria(
            rs.getInt("id"),
            rs.getString("puesto"),
            rs.getString("empresa"),
            new Categoria(rs.getInt("id_categoria"), rs.getString("nombre_categoria")),
            rs.getString("modalidad"),
            rs.getDate("fecha_cierre").toLocalDate(),
            rs.getInt("vacantes"),
            rs.getString("descripcion"),
            rs.getString("estado")
        );

    @Override
    public List<Convocatoria> listar() {
        String sql = "SELECT c.id, c.puesto, c.empresa, c.id_categoria, " +
                     "cat.nombre AS nombre_categoria, c.modalidad, c.fecha_cierre, " +
                     "c.vacantes, c.descripcion, c.estado " +
                     "FROM convocatoria c " +
                     "JOIN categoria cat ON cat.id = c.id_categoria " +
                     "ORDER BY c.id";
        return jdbcTemplate.query(sql, convocatoriaRowMapper);
    }

    @Override
    public void crear(Convocatoria c, int idCategoria) {
        String sql = "INSERT INTO convocatoria (puesto, empresa, id_categoria, modalidad, " +
                     "fecha_cierre, vacantes, descripcion, estado) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql,
            c.getPuesto(), c.getEmpresa(), idCategoria,
            c.getModalidad(), c.getFechaCierre(),
            c.getVacantes(), c.getDescripcion(), c.getEstado());
    }

    @Override
    public void eliminar(int id) {
        // Eliminar hijos en orden para respetar FKs
        jdbcTemplate.update("DELETE FROM entrevista WHERE id_convocatoria = ?", id);
        jdbcTemplate.update(
            "DELETE FROM entrevista WHERE id_postulante IN (SELECT id FROM postulante WHERE id_convocatoria = ?)", id);
        jdbcTemplate.update(
            "DELETE FROM examen WHERE id_postulante IN (SELECT id FROM postulante WHERE id_convocatoria = ?)", id);
        jdbcTemplate.update("DELETE FROM postulante WHERE id_convocatoria = ?", id);
        jdbcTemplate.update("DELETE FROM convocatoria WHERE id = ?", id);
    }

    @Override
    public Convocatoria obtenerPorId(int id) {
        String sql = "SELECT c.id, c.puesto, c.empresa, c.id_categoria, " +
                     "cat.nombre AS nombre_categoria, c.modalidad, c.fecha_cierre, " +
                     "c.vacantes, c.descripcion, c.estado " +
                     "FROM convocatoria c " +
                     "JOIN categoria cat ON cat.id = c.id_categoria " +
                     "WHERE c.id = ?";
        return jdbcTemplate.queryForObject(sql, convocatoriaRowMapper, id);
    }
}
