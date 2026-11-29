package com.tienda.modelos;

import com.fasterxml.jackson.annotation.JsonIgnore;

public class Imagen {

    private Integer idImagen;
    private String tipo;
    private byte[] datos;
    private String url;

    public Imagen() {
    }

    public Imagen(Integer idImagen, String tipo, byte[] datos) {
        this.idImagen = idImagen;
        this.tipo = tipo;
        this.datos = datos;
        this.url = "api/imagenes/" + idImagen;
    }

    public Integer getIdImagen() {
        return idImagen;
    }

    public void setIdImagen(Integer idImagen) {
        this.idImagen = idImagen;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    @JsonIgnore
    public byte[] getDatos() {
        return datos;
    }

    public void setDatos(byte[] datos) {
        this.datos = datos;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }
}
