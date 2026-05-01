package com.recruitpro.examen;

import com.recruitpro.postulante.Postulante;
import org.springframework.format.annotation.DateTimeFormat;
import java.time.LocalDate;

public class Examen {

    private int id;
    private Postulante postulante;
    private String tipo;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate fecha;

    private Integer puntaje;
    private String resultado;
    private String evaluador;
    private String observaciones;

    public Examen() {}

    public Examen(int id, Postulante postulante, String tipo, LocalDate fecha,
                  Integer puntaje, String resultado, String evaluador, String observaciones) {
        this.id = id;
        this.postulante = postulante;
        this.tipo = tipo;
        this.fecha = fecha;
        this.puntaje = puntaje;
        this.resultado = resultado;
        this.evaluador = evaluador;
        this.observaciones = observaciones;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public Postulante getPostulante() { return postulante; }
    public void setPostulante(Postulante postulante) { this.postulante = postulante; }

    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }

    public LocalDate getFecha() { return fecha; }
    public void setFecha(LocalDate fecha) { this.fecha = fecha; }

    public Integer getPuntaje() { return puntaje; }
    public void setPuntaje(Integer puntaje) { this.puntaje = puntaje; }

    public String getResultado() { return resultado; }
    public void setResultado(String resultado) { this.resultado = resultado; }

    public String getEvaluador() { return evaluador; }
    public void setEvaluador(String evaluador) { this.evaluador = evaluador; }

    public String getObservaciones() { return observaciones; }
    public void setObservaciones(String observaciones) { this.observaciones = observaciones; }
}
