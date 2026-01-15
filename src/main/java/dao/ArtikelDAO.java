package dao;

import model.Artikel;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ArtikelDAO {

    // Simpan artikel baru
    public boolean insert(Artikel a) {
        String sql = "INSERT INTO artikel (id_user_dokter, judul, konten, kategori) VALUES (?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, a.getIdUserDokter());
            ps.setString(2, a.getJudul());
            ps.setString(3, a.getKonten());
            ps.setString(4, a.getKategori());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // Ambil semua artikel untuk Landing Page (Join dengan Users untuk nama Dokter)
    public List<Artikel> getAll() {
        List<Artikel> list = new ArrayList<>();
        String sql = "SELECT a.*, u.nama_lengkap FROM artikel a " +
                     "JOIN users u ON a.id_user_dokter = u.id_user " +
                     "ORDER BY a.tanggal_publikasi DESC";
        try (Connection c = DBConnection.getConnection();
             Statement s = c.createStatement();
             ResultSet rs = s.executeQuery(sql)) {
            while (rs.next()) {
                Artikel a = new Artikel();
                a.setIdArtikel(rs.getInt("id_artikel"));
                a.setJudul(rs.getString("judul"));
                a.setKonten(rs.getString("konten"));
                a.setKategori(rs.getString("kategori"));
                a.setNamaPenulis(rs.getString("nama_lengkap"));
                a.setTanggalPublikasi(rs.getTimestamp("tanggal_publikasi"));
                list.add(a);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
    public Artikel getById(int id) {
        String sql = "SELECT a.*, u.nama_lengkap FROM artikel a JOIN users u ON a.id_user_dokter = u.id_user WHERE a.id_artikel = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Artikel a = new Artikel();
                a.setIdArtikel(rs.getInt("id_artikel"));
                a.setJudul(rs.getString("judul"));
                a.setKonten(rs.getString("konten"));
                a.setKategori(rs.getString("kategori"));
                a.setNamaPenulis(rs.getString("nama_lengkap"));
                a.setTanggalPublikasi(rs.getTimestamp("tanggal_publikasi"));
                return a;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
    
    public boolean delete(int id) {
        String sql = "DELETE FROM artikel WHERE id_artikel = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { 
            e.printStackTrace(); 
            return false; 
        }
    }
}