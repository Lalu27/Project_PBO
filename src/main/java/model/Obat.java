package model;

public class Obat {
    private int idObat;
    private String namaObat;
    private String kegunaan;
    private String gejalaTerkait;

    // Getter & Setter (Wajib ada)
    public int getIdObat() { return idObat; }
    public void setIdObat(int idObat) { this.idObat = idObat; }

    public String getNamaObat() { return namaObat; }
    public void setNamaObat(String namaObat) { this.namaObat = namaObat; }

    public String getKegunaan() { return kegunaan; }
    public void setKegunaan(String kegunaan) { this.kegunaan = kegunaan; }

    public String getGejalaTerkait() { return gejalaTerkait; }
    public void setGejalaTerkait(String gejalaTerkait) { this.gejalaTerkait = gejalaTerkait; }
}