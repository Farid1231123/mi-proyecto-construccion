package com.recruitpro.postulante;

import com.recruitpro.convocatoria.Convocatoria;

public class Postulante {

    private int id;
    private String nombres;
    private String apellidos;
    private String dni;
    private String correo;
    private String telefono;
    private Convocatoria convocatoria;
    private String nivelExperiencia;
    private String resumen;
    private String estado;

    public Postulante() {}

    public Postulante(int id, String nombres, String apellidos, String dni,
                      String correo, String telefono, Convocatoria convocatoria,
                      String nivelExperiencia, String resumen, String estado) {
        this.id = id;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.dni = dni;
        this.correo = correo;
        this.telefono = telefono;
        this.convocatoria = convocatoria;
        this.nivelExperiencia = nivelExperiencia;
        this.resumen = resumen;
        this.estado = estado;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombres() { return nombres; }
    public void setNombres(String nombres) { this.nombres = nombres; }

    public String getApellidos() { return apellidos; }
    public void setApellidos(String apellidos) { this.apellidos = apellidos; }

    public String getDni() { return dni; }
    public void setDni(String dni) { this.dni = dni; }

    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }

    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }

    public Convocatoria getConvocatoria() { return convocatoria; }
    public void setConvocatoria(Convocatoria convocatoria) { this.convocatoria = convocatoria; }

    public String getNivelExperiencia() { return nivelExperiencia; }
    public void setNivelExperiencia(String nivelExperiencia) { this.nivelExperiencia = nivelExperiencia; }

    public String getResumen() { return resumen; }
    public void setResumen(String resumen) { this.resumen = resumen; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getNombreCompleto() { return nombres + " " + apellidos; }
}
