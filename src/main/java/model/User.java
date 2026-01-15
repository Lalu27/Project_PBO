package model;

public class User {
    private int idUser;
    private String username;
    private String password;
    private String role;
    
    // Data Profil
    private String namaLengkap;
    private String telepon;
    private String alamat;
    private String jenisKelamin;
    
    // === TAMBAHAN BARU (HELPER) ===
    // Variabel ini tidak ada di tabel users, tapi diisi lewat Query "Pintar"
    private String statusPasien; 

    // ================= GETTER & SETTER =================

    public int getIdUser() { return idUser; }
    public void setIdUser(int idUser) { this.idUser = idUser; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getNamaLengkap() { return namaLengkap; }
    public void setNamaLengkap(String namaLengkap) { this.namaLengkap = namaLengkap; }

    public String getTelepon() { return telepon; }
    public void setTelepon(String telepon) { this.telepon = telepon; }

    public String getAlamat() { return alamat; }
    public void setAlamat(String alamat) { this.alamat = alamat; }

    public String getJenisKelamin() { return jenisKelamin; }
    public void setJenisKelamin(String jenisKelamin) { this.jenisKelamin = jenisKelamin; }

    // Getter Setter Status
    public String getStatusPasien() { return statusPasien; }
    public void setStatusPasien(String statusPasien) { this.statusPasien = statusPasien; }
}