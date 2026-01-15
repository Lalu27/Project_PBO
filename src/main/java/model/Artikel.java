package model;

import java.sql.Timestamp;

public class Artikel {
    private int idArtikel;
    private int idUserDokter;
    private String namaPenulis; // Untuk menampung nama dokter dari join
    private String judul;
    private String konten;
    private String kategori;
    private String fotoBanner;
    private Timestamp tanggalPublikasi;

    // Getter dan Setter
    public int getIdArtikel() { return idArtikel; }
    public void setIdArtikel(int id) { this.idArtikel = id; }
    public String getJudul() { return judul; }
    public void setJudul(String judul) { this.judul = judul; }
    public String getKonten() { return konten; }
    public void setKonten(String konten) { this.konten = konten; }
    public String getKategori() { return kategori; }
    public void setKategori(String kategori) { this.kategori = kategori; }
    public String getNamaPenulis() { return namaPenulis; }
    public void setNamaPenulis(String nama) { this.namaPenulis = nama; }
    public int getIdUserDokter() { return idUserDokter; }
    public void setIdUserDokter(int id) { this.idUserDokter = id; }
    public Timestamp getTanggalPublikasi() { return tanggalPublikasi; }
    public void setTanggalPublikasi(Timestamp t) { this.tanggalPublikasi = t; }
}