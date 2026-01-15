package dao;

import model.Jadwal;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JadwalDAO {

    // 1. Perbaikan: Cari jadwal berdasarkan ID USER dokter
    public List<Jadwal> getByDokter(int idUser) {
        List<Jadwal> list = new ArrayList<>();
        // Query ini memastikan kita mencari jadwal milik Dokter yang id_user-nya sesuai session login
        String sql = "SELECT j.*, d.nama_dokter, d.spesialis FROM jadwal j " +
                     "JOIN dokter d ON j.id_dokter = d.id_dokter " +
                     "WHERE d.id_user = ? ORDER BY j.id_jadwal DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setInt(1, idUser); // Mengirim ID User (misal dr_gunawan = 9)
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Jadwal j = new Jadwal();
                j.setIdJadwal(rs.getInt("id_jadwal"));
                j.setIdDokter(rs.getInt("id_dokter"));
                j.setHari(rs.getString("hari"));
                j.setJamMulai(rs.getString("jam_mulai"));
                j.setJamSelesai(rs.getString("jam_selesai"));
                j.setNamaDokter(rs.getString("nama_dokter"));
                j.setSpesialis(rs.getString("spesialis")); 
                list.add(j);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
    // 2. Ambil SEMUA jadwal (Untuk Admin)
    public List<Jadwal> getAll() {
        List<Jadwal> list = new ArrayList<>();
        String sql = "SELECT j.*, d.nama_dokter, d.spesialis FROM jadwal j " +
                     "JOIN dokter d ON j.id_dokter = d.id_dokter " +
                     "ORDER BY d.nama_dokter ASC, j.id_jadwal DESC";
        try (Connection c = DBConnection.getConnection();
             Statement s = c.createStatement();
             ResultSet rs = s.executeQuery(sql)) {

            while (rs.next()) {
                Jadwal j = new Jadwal();
                j.setIdJadwal(rs.getInt("id_jadwal"));
                j.setIdDokter(rs.getInt("id_dokter"));
                j.setHari(rs.getString("hari"));
                j.setJamMulai(rs.getString("jam_mulai"));
                j.setJamSelesai(rs.getString("jam_selesai"));
                j.setNamaDokter(rs.getString("nama_dokter"));
                j.setSpesialis(rs.getString("spesialis")); 
                list.add(j);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 3. Tambah Jadwal Baru (Sudah Benar menggunakan Subquery)
    public boolean insert(Jadwal j, int idUser) {
        String sql = "INSERT INTO jadwal (id_dokter, hari, jam_mulai, jam_selesai) " +
                     "VALUES ((SELECT id_dokter FROM dokter WHERE id_user = ?), ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, idUser); 
            ps.setString(2, j.getHari());
            ps.setString(3, j.getJamMulai());
            ps.setString(4, j.getJamSelesai());

            return ps.executeUpdate() > 0;
        } catch (Exception e) { 
            e.printStackTrace(); 
            return false;
        }
    }

    // 4. Hapus Jadwal
    public boolean delete(int idJadwal) {
        String sql = "DELETE FROM jadwal WHERE id_jadwal = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idJadwal);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { 
            e.printStackTrace(); 
            return false;
        }
    }
}