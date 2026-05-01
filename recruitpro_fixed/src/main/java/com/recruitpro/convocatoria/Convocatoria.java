package com.recruitpro.convocatoria;

import com.recruitpro.categoria.Categoria;
import org.springframework.format.annotation.DateTimeFormat;
import java.time.LocalDate;

public class Convocatoria {

    private int id;
    private String puesto;
    private String empresa;
    private Categoria categoria;
    private String modalidad;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate fechaCierre;

    private int vacantes;
    private String descripcion;
    private String estado;

    public Convocatoria() {}

    public Convocatoria(int id, String puesto, String empresa, Categoria categoria,
                        String modalidad, LocalDate fechaCierre, int vacantes,
                        String descripcion, String estado) {
        this.id = id;
        this.puesto = puesto;
        this.empresa = empresa;
        this.categoria = categoria;
        this.modalidad = modalidad;
        this.fechaCierre = fechaCierre;
        this.vacantes = vacantes;
        this.descripcion = descripcion;
        this.estado = estado;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getPuesto() { return puesto; }
    public void setPuesto(String puesto) { this.puesto = puesto; }

    public String getEmpresa() { return empresa; }
    public void setEmpresa(String empresa) { this.empresa = empresa; }

    public Categoria getCategoria() { return categoria; }
    public void setCategoria(Categoria categoria) { this.categoria = categoria; }

    public String getModalidad() { return modalidad; }
    public void setModalidad(String modalidad) { this.modalidad = modalidad; }

    public LocalDate getFechaCierre() { return fechaCierre; }
    public void setFechaCierre(LocalDate fechaCierre) { this.fechaCierre = fechaCierre; }

    public int getVacantes() { return vacantes; }
    public void setVacantes(int vacantes) { this.vacantes = vacantes; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}
