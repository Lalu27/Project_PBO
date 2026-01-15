package dao;

import model.Konsultasi;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class KonsultasiDAO {

    // ==========================================================
    // 1. INSERT (MENGEMBALIKAN ID BARU)
    // ==========================================================
    public int insert(Konsultasi k) {
        int generatedId = -1; 
        String sql = "INSERT INTO konsultasi (id_user, id_dokter, tanggal, keluhan, status) VALUES (?, ?, ?, ?, 'Menunggu')";
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setInt(1, k.getIdUser());
            ps.setInt(2, k.getIdDokter());
            ps.setDate(3, k.getTanggal());
            ps.setString(4, k.getKeluhan());
            ps.executeUpdate();
            
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                generatedId = rs.getInt(1); 
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return generatedId;
    }

    // ==========================================================
    // 2. CEK DUPLIKAT ROOM (ANTI DUPLIKAT)
    // ==========================================================
    public int getRoomId(int idUser, int idDokter) {
        int idKonsul = -1; 
        String sql = "SELECT id_konsultasi FROM konsultasi WHERE id_user=? AND id_dokter=? ORDER BY id_konsultasi DESC LIMIT 1";
        
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            ps.setInt(2, idDokter);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                idKonsul = rs.getInt("id_konsultasi");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return idKonsul;
    }

    // ==========================================================
    // 3. GET KHUSUS DOKTER (Berdasarkan ID User Login Dokter)
    // ==========================================================
    public List<Konsultasi> getByDokter(int idUserDokter) {
        List<Konsultasi> list = new ArrayList<>();
        // Query memfilter chat berdasarkan id_user milik dokter
        // Pastikan baris 62 di KonsultasiDAO tetap seperti ini:
        String sql = "SELECT k.*, u.nama_lengkap AS nama_pasien FROM konsultasi k " + 
                     "JOIN dokter d ON k.id_dokter = d.id_dokter " +
                     "JOIN users u ON k.id_user = u.id_user " +
                     "WHERE d.id_user = ? " +
                     "ORDER BY k.id_konsultasi DESC";
                     
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idUserDokter);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapToModel(rs));
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return list;
    }

    // =====================
    // 4. GET BY USER (PASIEN)
    // =====================
    public List<Konsultasi> getByUser(int idUser) {
        List<Konsultasi> list = new ArrayList<>();
        String sql = "SELECT k.*, d.nama_dokter FROM konsultasi k " +
                     "JOIN dokter d ON k.id_dokter = d.id_dokter " +
                     "WHERE k.id_user=? ORDER BY k.tanggal DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapToModel(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // =====================
    // 5. GET ALL (ADMIN)
    // =====================
    public List<Konsultasi> getAll() {
        List<Konsultasi> list = new ArrayList<>();
        String sql = "SELECT k.*, d.nama_dokter, u.username FROM konsultasi k " +
                     "JOIN dokter d ON k.id_dokter = d.id_dokter " +
                     "JOIN users u ON k.id_user = u.id_user " +
                     "ORDER BY k.id_konsultasi DESC";
        try (Connection c = DBConnection.getConnection();
             Statement s = c.createStatement();
             ResultSet rs = s.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapToModel(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // =====================
    // 6. UPDATE HASIL (ADMIN)
    // =====================
    public void updateHasil(int id, String diagnosa, String tindakan, String status) {
        String sql = "UPDATE konsultasi SET diagnosa=?, tindakan=?, status=? WHERE id_konsultasi=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, diagnosa);
            ps.setString(2, tindakan);
            ps.setString(3, status);
            ps.setInt(4, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Helper Mapping
    private Konsultasi mapToModel(ResultSet rs) throws SQLException {
        Konsultasi k = new Konsultasi();
        k.setIdKonsultasi(rs.getInt("id_konsultasi"));
        k.setIdUser(rs.getInt("id_user"));
        k.setIdDokter(rs.getInt("id_dokter"));
        k.setTanggal(rs.getDate("tanggal"));
        k.setKeluhan(rs.getString("keluhan"));
        k.setDiagnosa(rs.getString("diagnosa"));
        k.setTindakan(rs.getString("tindakan"));
        k.setStatus(rs.getString("status"));
        
        // Mengisi nama berdasarkan kolom yang tersedia di ResultSet
        try { k.setNamaDokter(rs.getString("nama_dokter")); } catch (Exception e) {}
        try { k.setNamaPasien(rs.getString("nama_pasien")); } catch (Exception e) {}
        try { if(k.getNamaPasien() == null) k.setNamaPasien(rs.getString("username")); } catch (Exception e) {}
        
        return k;
    }
}