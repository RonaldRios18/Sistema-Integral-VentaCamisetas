package com.entidad;

public class Usuario {

    private int cod_usu; 
    private String nom_usu; 
    private String ape_usu;
    private String dni_usu; 
    private int eda_usu; 
    private String log_usu; 
    private String pas_usu;
    private String correo_usu; 
    private String est_usu;    

   
    public Usuario() {
        super();
    }

    
    public Usuario(int cod_usu, String nom_usu, String ape_usu, String dni_usu, int eda_usu, String log_usu, 
                   String pas_usu, String correo_usu, String est_usu) {
        super();
        this.cod_usu = cod_usu;
        this.nom_usu = nom_usu;
        this.ape_usu = ape_usu;
        this.dni_usu = dni_usu;
        this.eda_usu = eda_usu;
        this.log_usu = log_usu;
        this.pas_usu = pas_usu;
        this.correo_usu = correo_usu; 
        this.est_usu = est_usu;      
    }

 

    public int getCod_usu() {
        return cod_usu;
    }

    public void setCod_usu(int cod_usu) {
        this.cod_usu = cod_usu;
    }

    public String getNom_usu() {
        return nom_usu;
    }

    public void setNom_usu(String nom_usu) {
        this.nom_usu = nom_usu;
    }

    public String getApe_usu() {
        return ape_usu;
    }

    public void setApe_usu(String ape_usu) {
        this.ape_usu = ape_usu;
    }

    public String getDni_usu() {
        return dni_usu;
    }

    public void setDni_usu(String dni_usu) {
        this.dni_usu = dni_usu;
    }

    public int getEda_usu() {
        return eda_usu;
    }

    public void setEda_usu(int eda_usu) {
        this.eda_usu = eda_usu;
    }

    public String getLog_usu() {
        return log_usu;
    }

    public void setLog_usu(String log_usu) {
        this.log_usu = log_usu;
    }

    public String getPas_usu() {
        return pas_usu;
    }

    public void setPas_usu(String pas_usu) {
        this.pas_usu = pas_usu;
    }

    public String getCorreo_usu() {
        return correo_usu;
    }

    public void setCorreo_usu(String correo_usu) {
        this.correo_usu = correo_usu;
    }

    public String getEst_usu() {
        return est_usu;
    }

    public void setEst_usu(String est_usu) {
        this.est_usu = est_usu;
    }
}
