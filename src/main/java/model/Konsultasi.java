package model;

import java.sql.Date;

public class Konsultasi {

    private int idKonsultasi;
    private int idUser;
    private int idDokter;
    private Date tanggal;
    private String keluhan;
    private String diagnosa;
    private String tindakan;
    private String status;

    // === TAMBAHAN BARU (Wadah untuk Nama) ===
    private String namaDokter;
    private String namaPasien; // Kita akan isi ini dengan Username dari tabel users

    // =================================
    // GETTER & SETTER
    // =================================

    public int getIdKonsultasi() {
        return idKonsultasi;
    }

    public void setIdKonsultasi(int idKonsultasi) {
        this.idKonsultasi = idKonsultasi;
    }

    public int getIdUser() {
        return idUser;
    }

    public void setIdUser(int idUser) {
        this.idUser = idUser;
    }

    public int getIdDokter() {
        return idDokter;
    }

    public void setIdDokter(int idDokter) {
        this.idDokter = idDokter;
    }

    public Date getTanggal() {
        return tanggal;
    }

    public void setTanggal(Date tanggal) {
        this.tanggal = tanggal;
    }

    public String getKeluhan() {
        return keluhan;
    }

    public void setKeluhan(String keluhan) {
        this.keluhan = keluhan;
    }

    public String getDiagnosa() {
        return diagnosa;
    }

    public void setDiagnosa(String diagnosa) {
        this.diagnosa = diagnosa;
    }

    public String getTindakan() {
        return tindakan;
    }

    public void setTindakan(String tindakan) {
        this.tindakan = tindakan;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    // === GETTER SETTER BARU ===
    
    public String getNamaDokter() {
        return namaDokter;
    }

    public void setNamaDokter(String namaDokter) {
        this.namaDokter = namaDokter;
    }

    public String getNamaPasien() {
        return namaPasien;
    }

    public void setNamaPasien(String namaPasien) {
        this.namaPasien = namaPasien;
    }
}