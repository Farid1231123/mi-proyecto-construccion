package com.recruitpro.entrevista;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.recruitpro.convocatoria.Convocatoria;
import com.recruitpro.postulante.Postulante;

@Repository
public class EntrevistaRepository implements EntrevistaDAO {

    private final JdbcTemplate jdbcTemplate;

    public EntrevistaRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Entrevista> entrevistaRowMapper = (rs, rowNum) -> {
        Postulante p = new Postulante();
        p.setId(rs.getInt("id_postulante"));
        p.setNombres(rs.getString("nombres"));
        p.setApellidos(rs.getString("apellidos"));

        Convocatoria c = new Convocatoria();
        c.setId(rs.getInt("id_convocatoria"));
        c.setPuesto(rs.getString("puesto"));

        return new Entrevista(
            rs.getInt("id"),
            p,
            c,
            rs.getString("entrevistador"),
            rs.getString("modalidad"),
            rs.getDate("fecha").toLocalDate(),
            rs.getTime("hora").toLocalTime(),
            rs.getString("estado"),
            rs.getString("resultado"),
            rs.getString("observaciones")
        );
    };

    private static final String BASE_SQL =
        "SELECT e.id, e.id_postulante, e.id_convocatoria, e.entrevistador, " +
        "e.modalidad, e.fecha, e.hora, e.estado, e.resultado, e.observaciones, " +
        "p.nombres, p.apellidos, c.puesto " +
        "FROM entrevista e " +
        "JOIN postulante p ON p.id = e.id_postulante " +
        "JOIN convocatoria c ON c.id = e.id_convocatoria ";

    @Override
    public List<Entrevista> listar() {
        return jdbcTemplate.query(BASE_SQL + "ORDER BY e.fecha, e.hora", entrevistaRowMapper);
    }

    @Override
    public void crear(Entrevista e, int idPostulante, int idConvocatoria) {
        String sql = "INSERT INTO entrevista (id_postulante, id_convocatoria, entrevistador, " +
                     "modalidad, fecha, hora, estado, observaciones) " +
                     "VALUES (?, ?, ?, ?, ?, ?, 'Pendiente', ?)";
        jdbcTemplate.update(sql,
            idPostulante, idConvocatoria, e.getEntrevistador(),
            e.getModalidad(), e.getFecha(), e.getHora(), e.getObservaciones());
    }

    @Override
    public void registrarResultado(int id, String resultado, String observaciones) {
        String sql = "UPDATE entrevista SET resultado = ?, observaciones = ?, estado = 'Realizada' WHERE id = ?";
        jdbcTemplate.update(sql, resultado, observaciones, id);
    }

    @Override
    public void cancelar(int id) {
        String sql = "UPDATE entrevista SET estado = 'Cancelada' WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }
}
