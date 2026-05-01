package com.recruitpro.postulante;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.recruitpro.categoria.Categoria;
import com.recruitpro.convocatoria.Convocatoria;

@Repository
public class PostulanteRepository implements PostulanteDAO {

    private final JdbcTemplate jdbcTemplate;

    public PostulanteRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Postulante> postulanteRowMapper = (rs, rowNum) ->
        new Postulante(
            rs.getInt("id"),
            rs.getString("nombres"),
            rs.getString("apellidos"),
            rs.getString("dni"),
            rs.getString("correo"),
            rs.getString("telefono"),
            new Convocatoria(
                rs.getInt("id_convocatoria"),
                rs.getString("puesto"),
                rs.getString("empresa"),
                new Categoria(rs.getInt("id_categoria"), rs.getString("nombre_categoria")),
                rs.getString("modalidad"),
                rs.getDate("fecha_cierre").toLocalDate(),
                rs.getInt("vacantes"),
                rs.getString("descripcion"),
                rs.getString("estado_conv")
            ),
            rs.getString("nivel_experiencia"),
            rs.getString("resumen"),
            rs.getString("estado")
        );

    private static final String BASE_SQL =
        "SELECT p.id, p.nombres, p.apellidos, p.dni, p.correo, p.telefono, " +
        "p.nivel_experiencia, p.resumen, p.estado, " +
        "c.id AS id_convocatoria, c.puesto, c.empresa, c.modalidad, " +
        "c.fecha_cierre, c.vacantes, c.descripcion, c.estado AS estado_conv, " +
        "c.id_categoria, cat.nombre AS nombre_categoria " +
        "FROM postulante p " +
        "JOIN convocatoria c ON c.id = p.id_convocatoria " +
        "JOIN categoria cat ON cat.id = c.id_categoria ";

    @Override
    public List<Postulante> listar() {
        return jdbcTemplate.query(BASE_SQL + "ORDER BY p.id", postulanteRowMapper);
    }

    @Override
    public void crear(Postulante p, int idConvocatoria) {
        String sql = "INSERT INTO postulante (nombres, apellidos, dni, correo, telefono, " +
                     "id_convocatoria, nivel_experiencia, resumen, estado) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'Registrado')";
        jdbcTemplate.update(sql,
            p.getNombres(), p.getApellidos(), p.getDni(),
            p.getCorreo(), p.getTelefono(), idConvocatoria,
            p.getNivelExperiencia(), p.getResumen());
    }

    @Override
    public void eliminar(int id) {
        jdbcTemplate.update("DELETE FROM entrevista WHERE id_postulante = ?", id);
        jdbcTemplate.update("DELETE FROM examen     WHERE id_postulante = ?", id);
        jdbcTemplate.update("DELETE FROM postulante WHERE id = ?", id);
    }

    @Override
    public Postulante obtenerPorId(int id) {
        return jdbcTemplate.queryForObject(BASE_SQL + "WHERE p.id = ?", postulanteRowMapper, id);
    }
}
