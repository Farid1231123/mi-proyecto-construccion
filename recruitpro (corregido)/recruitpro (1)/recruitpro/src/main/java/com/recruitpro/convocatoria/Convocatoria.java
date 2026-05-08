package com.recruitpro.convocatoria;

public class Convocatoria {

    private Long id;
    private String puesto;
    private String empresa;
    private String modalidad;
    private int vacantes;
    private String estado;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getPuesto() { return puesto; }
    public void setPuesto(String puesto) { this.puesto = puesto; }

    public String getEmpresa() { return empresa; }
    public void setEmpresa(String empresa) { this.empresa = empresa; }

    public String getModalidad() { return modalidad; }
    public void setModalidad(String modalidad) { this.modalidad = modalidad; }

    public int getVacantes() { return vacantes; }
    public void setVacantes(int vacantes) { this.vacantes = vacantes; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}