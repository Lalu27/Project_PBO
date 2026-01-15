package model;

public class Jadwal {
    private int idJadwal;
    private int idDokter;
    
    // Field Baru sesuai Database
    private String hari;       // Contoh: "Senin"
    private String jamMulai;   // Contoh: "08:00"
    private String jamSelesai; // Contoh: "12:00"
    
    // Helper untuk JOIN (Agar bisa menampilkan nama dokter di tabel)
    private String namaDokter;
    private String spesialis;

    // ================= GETTER & SETTER =================

    public int getIdJadwal() { 
        return idJadwal; 
    }
    public void setIdJadwal(int idJadwal) { 
        this.idJadwal = idJadwal; 
    }

    public int getIdDokter() {
        return idDokter; 
    }
    public void setIdDokter(int idDokter) { 
        this.idDokter = idDokter;
    }

    public String getHari() {
        return hari;
    }
    public void setHari(String hari) {
        this.hari = hari;
    }

    public String getJamMulai() {
        return jamMulai; 
    }
    public void setJamMulai(String jamMulai) { 
        this.jamMulai = jamMulai; 
    }

    public String getJamSelesai() {
        return jamSelesai; 
    }
    public void setJamSelesai(String jamSelesai) { 
        this.jamSelesai = jamSelesai; 
    }

    // Getter Setter untuk Data Tambahan (JOIN)
    public String getNamaDokter() {
        return namaDokter;
    }
    public void setNamaDokter(String namaDokter) { 
        this.namaDokter = namaDokter;
    }

    public String getSpesialis() {
        return spesialis; 
    }
    public void setSpesialis(String spesialis) { 
        this.spesialis = spesialis; 
    }
}