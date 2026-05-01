package com.recruitpro.examen;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.recruitpro.convocatoria.Convocatoria;
import com.recruitpro.postulante.Postulante;

@Repository
public class ExamenRepository implements ExamenDAO {

    private final JdbcTemplate jdbcTemplate;

    public ExamenRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Examen> examenRowMapper = (rs, rowNum) -> {
        // Leer puntaje y verificar null inmediatamente (wasNull() debe ser la próxima llamada)
        int puntajeRaw = rs.getInt("puntaje");
        Integer puntaje = rs.wasNull() ? null : puntajeRaw;

        Postulante p = new Postulante();
        p.setId(rs.getInt("id_postulante"));
        p.setNombres(rs.getString("nombres"));
        p.setApellidos(rs.getString("apellidos"));

        Convocatoria c = new Convocatoria();
        c.setPuesto(rs.getString("puesto"));
        p.setConvocatoria(c);

        return new Examen(
            rs.getInt("id"),
            p,
            rs.getString("tipo"),
            rs.getDate("fecha").toLocalDate(),
            puntaje,
            rs.getString("resultado"),
            rs.getString("evaluador"),
            rs.getString("observaciones")
        );
    };

    private static final String BASE_SQL =
        "SELECT e.puntaje, e.id, e.id_postulante, e.tipo, e.fecha, " +
        "e.resultado, e.evaluador, e.observaciones, " +
        "p.nombres, p.apellidos, c.puesto " +
        "FROM examen e " +
        "JOIN postulante p ON p.id = e.id_postulante " +
        "JOIN convocatoria c ON c.id = p.id_convocatoria ";

    @Override
    public List<Examen> listar() {
        return jdbcTemplate.query(BASE_SQL + "ORDER BY e.id", examenRowMapper);
    }

    @Override
    public List<Examen> listarPorTipo(String tipo) {
        return jdbcTemplate.query(BASE_SQL + "WHERE e.tipo = ? ORDER BY e.id",
                examenRowMapper, tipo);
    }

    @Override
    public void crear(Examen e, int idPostulante) {
        String sql = "INSERT INTO examen (id_postulante, tipo, fecha, puntaje, resultado, " +
                     "evaluador, observaciones) VALUES (?, ?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql,
            idPostulante, e.getTipo(), e.getFecha(),
            e.getPuntaje(), e.getResultado(),
            e.getEvaluador(), e.getObservaciones());
    }

    @Override
    public void actualizar(Examen e) {
        String sql = "UPDATE examen SET puntaje = ?, resultado = ?, observaciones = ? WHERE id = ?";
        jdbcTemplate.update(sql,
            e.getPuntaje(), e.getResultado(), e.getObservaciones(), e.getId());
    }
}
