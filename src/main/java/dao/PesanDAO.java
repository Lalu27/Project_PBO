package dao;

import model.Pesan;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PesanDAO {

    // 1. KIRIM PESAN BARU
    public void kirimPesan(Pesan p) {
        String sql = "INSERT INTO chat_message (id_konsultasi, pengirim, isi_pesan) VALUES (?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, p.getIdKonsultasi());
            ps.setString(2, p.getPengirim());
            ps.setString(3, p.getIsiPesan());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 2. AMBIL HISTORY CHAT BERDASARKAN ID KONSULTASI
    public List<Pesan> getPesanByKonsultasi(int idKonsul) {
        List<Pesan> list = new ArrayList<>();
        String sql = "SELECT * FROM chat_message WHERE id_konsultasi = ? ORDER BY waktu ASC";
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idKonsul);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Pesan p = new Pesan();
                p.setIdChat(rs.getInt("id_chat"));
                p.setIdKonsultasi(rs.getInt("id_konsultasi"));
                p.setPengirim(rs.getString("pengirim"));
                p.setIsiPesan(rs.getString("isi_pesan"));
                p.setWaktu(rs.getTimestamp("waktu"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}