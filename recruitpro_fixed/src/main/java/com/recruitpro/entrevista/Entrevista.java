package com.recruitpro.entrevista;

import com.recruitpro.convocatoria.Convocatoria;
import com.recruitpro.postulante.Postulante;
import org.springframework.format.annotation.DateTimeFormat;
import java.time.LocalDate;
import java.time.LocalTime;

public class Entrevista {

    private int id;
    private Postulante postulante;
    private Convocatoria convocatoria;
    private String entrevistador;
    private String modalidad;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate fecha;

    @DateTimeFormat(pattern = "HH:mm")
    private LocalTime hora;

    private String estado;
    private String resultado;
    private String observaciones;

    public Entrevista() {}

    public Entrevista(int id, Postulante postulante, Convocatoria convocatoria,
                      String entrevistador, String modalidad, LocalDate fecha,
                      LocalTime hora, String estado, String resultado, String observaciones) {
        this.id = id;
        this.postulante = postulante;
        this.convocatoria = convocatoria;
        this.entrevistador = entrevistador;
        this.modalidad = modalidad;
        this.fecha = fecha;
        this.hora = hora;
        this.estado = estado;
        this.resultado = resultado;
        this.observaciones = observaciones;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public Postulante getPostulante() { return postulante; }
    public void setPostulante(Postulante postulante) { this.postulante = postulante; }

    public Convocatoria getConvocatoria() { return convocatoria; }
    public void setConvocatoria(Convocatoria convocatoria) { this.convocatoria = convocatoria; }

    public String getEntrevistador() { return entrevistador; }
    public void setEntrevistador(String entrevistador) { this.entrevistador = entrevistador; }

    public String getModalidad() { return modalidad; }
    public void setModalidad(String modalidad) { this.modalidad = modalidad; }

    public LocalDate getFecha() { return fecha; }
    public void setFecha(LocalDate fecha) { this.fecha = fecha; }

    public LocalTime getHora() { return hora; }
    public void setHora(LocalTime hora) { this.hora = hora; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getResultado() { return resultado; }
    public void setResultado(String resultado) { this.resultado = resultado; }

    public String getObservaciones() { return observaciones; }
    public void setObservaciones(String observaciones) { this.observaciones = observaciones; }
}
