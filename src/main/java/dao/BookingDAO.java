package dao;

import model.Booking;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    // 1. GET ALL (Untuk Admin - Melihat semua booking di klinik)
    public List<Booking> getAll() {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, d.nama_dokter, u.username, j.hari, j.jam_mulai, j.jam_selesai " +
                     "FROM booking b " +
                     "JOIN jadwal j ON b.id_jadwal = j.id_jadwal " +
                     "JOIN dokter d ON j.id_dokter = d.id_dokter " +
                     "JOIN users u ON b.id_user = u.id_user " +
                     "ORDER BY b.id_booking DESC";
        try (Connection c = DBConnection.getConnection();
             Statement s = c.createStatement();
             ResultSet rs = s.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapToModel(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 2. GET BY DOKTER (PENTING: Menghilangkan error di Controller)
    public List<Booking> getByDokter(int idUserDokter) {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, d.nama_dokter, u.username, j.hari, j.jam_mulai, j.jam_selesai " +
                     "FROM booking b " +
                     "JOIN jadwal j ON b.id_jadwal = j.id_jadwal " +
                     "JOIN dokter d ON j.id_dokter = d.id_dokter " +
                     "JOIN users u ON b.id_user = u.id_user " + 
                     "WHERE d.id_user = ? " + 
                     "ORDER BY b.id_booking DESC";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idUserDokter);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapToModel(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 3. GET BY USER (Untuk Pasien melihat riwayat bookingnya sendiri)
    public List<Booking> getByUser(int idUser) {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, d.nama_dokter, j.hari, j.jam_mulai, j.jam_selesai " +
                     "FROM booking b " +
                     "JOIN jadwal j ON b.id_jadwal = j.id_jadwal " +
                     "JOIN dokter d ON j.id_dokter = d.id_dokter " +
                     "WHERE b.id_user = ? ORDER BY b.id_booking DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Booking b = new Booking();
                b.setIdBooking(rs.getInt("id_booking"));
                b.setTanggalDaftar(rs.getDate("tanggal_daftar"));
                b.setNamaDokter(rs.getString("nama_dokter"));
                b.setHari(rs.getString("hari"));
                b.setJamMulai(rs.getString("jam_mulai"));
                b.setJamSelesai(rs.getString("jam_selesai"));
                b.setStatus(rs.getString("status"));
                list.add(b);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 4. UPDATE STATUS (Approve/Reject)
    public void updateStatus(int id, String status) {
        String sql = "UPDATE booking SET status = ? WHERE id_booking = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
    
    public void delete(int idBooking) {
        String sql = "DELETE FROM booking WHERE id_booking = ?";
        try (Connection c = util.DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, idBooking);
            ps.executeUpdate();
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
    }
    
    public boolean insert(Booking b) {
        String sql = "INSERT INTO booking (id_user, id_jadwal, tanggal_daftar, status) VALUES (?, ?, ?, ?)";
        try (Connection c = util.DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, b.getIdUser());
            ps.setInt(2, b.getIdJadwal());
            ps.setDate(3, b.getTanggalDaftar());
            ps.setString(4, b.getStatus());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Helper: Mapping ResultSet ke Model Booking
    private Booking mapToModel(ResultSet rs) throws SQLException {
        Booking b = new Booking();
        b.setIdBooking(rs.getInt("id_booking"));
        b.setTanggalDaftar(rs.getDate("tanggal_daftar"));
        b.setNamaPasien(rs.getString("username"));
        b.setNamaDokter(rs.getString("nama_dokter"));
        b.setHari(rs.getString("hari"));
        b.setJamMulai(rs.getString("jam_mulai"));
        b.setJamSelesai(rs.getString("jam_selesai"));
        b.setStatus(rs.getString("status"));
        return b;
    }
}