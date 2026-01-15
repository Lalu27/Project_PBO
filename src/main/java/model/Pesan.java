package model;

import java.sql.Timestamp;

public class Pesan {
    private int idChat;
    private int idKonsultasi;
    private String pengirim; // 'pasien' atau 'dokter'
    private String isiPesan;
    private Timestamp waktu;

    // Getter Setter
    public int getIdChat() { return idChat; }
    public void setIdChat(int idChat) { this.idChat = idChat; }

    public int getIdKonsultasi() { return idKonsultasi; }
    public void setIdKonsultasi(int idKonsultasi) { this.idKonsultasi = idKonsultasi; }

    public String getPengirim() { return pengirim; }
    public void setPengirim(String pengirim) { this.pengirim = pengirim; }

    public String getIsiPesan() { return isiPesan; }
    public void setIsiPesan(String isiPesan) { this.isiPesan = isiPesan; }

    public Timestamp getWaktu() { return waktu; }
    public void setWaktu(Timestamp waktu) { this.waktu = waktu; }
}