package dao;

import model.User;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // 1. LOGIN
    public User login(String username, String password) {
        User user = null;
        String sql = "SELECT * FROM users WHERE username=? AND password=?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setIdUser(rs.getInt("id_user"));
                user.setUsername(rs.getString("username"));
                user.setRole(rs.getString("role"));
                // Ambil profil
                user.setNamaLengkap(rs.getString("nama_lengkap"));
                user.setTelepon(rs.getString("telepon"));
                user.setAlamat(rs.getString("alamat"));
                user.setJenisKelamin(rs.getString("jenis_kelamin"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return user;
    }

    // 2. REGISTER
    public boolean register(User user) {
        String sql = "INSERT INTO users (username, password, role) VALUES (?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getRole());
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // ==========================================================
    // 3. GET ALL PASIEN (DENGAN STATUS PINTAR)
    // ==========================================================
    public List<User> getAllPasien() {
        List<User> list = new ArrayList<>();
        
        // Logika: Jika user pernah ada di tabel booking ATAU konsultasi -> Pasien Lama
        // Jika tidak -> Pasien Baru
        String sql = 
            "SELECT u.*, " +
            "CASE " +
            "   WHEN EXISTS (SELECT 1 FROM booking b WHERE b.id_user = u.id_user) OR " +
            "        EXISTS (SELECT 1 FROM konsultasi k WHERE k.id_user = u.id_user) " +
            "   THEN 'Pasien Lama' " +
            "   ELSE 'Pasien Baru' " +
            "END AS status_keaktifan " +
            "FROM users u " +
            "WHERE u.role = 'user' " +
            "ORDER BY u.id_user ASC";
        
        try (Connection c = DBConnection.getConnection();
             Statement s = c.createStatement();
             ResultSet rs = s.executeQuery(sql)) {
            
            while (rs.next()) {
                User u = new User();
                u.setIdUser(rs.getInt("id_user"));
                u.setUsername(rs.getString("username"));
                u.setRole(rs.getString("role"));
                u.setNamaLengkap(rs.getString("nama_lengkap"));
                u.setTelepon(rs.getString("telepon"));
                u.setAlamat(rs.getString("alamat"));
                u.setJenisKelamin(rs.getString("jenis_kelamin"));
                
                // ISI STATUS DARI HASIL QUERY PINTAR TADI
                u.setStatusPasien(rs.getString("status_keaktifan"));
                
                list.add(u);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 4. UPDATE PROFIL
    public void updateProfil(User u) {
        String sql = "UPDATE users SET nama_lengkap=?, telepon=?, alamat=?, jenis_kelamin=? WHERE id_user=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, u.getNamaLengkap());
            ps.setString(2, u.getTelepon());
            ps.setString(3, u.getAlamat());
            ps.setString(4, u.getJenisKelamin());
            ps.setInt(5, u.getIdUser());
            
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // 5. DELETE
    public void delete(int id) {
        String sql = "DELETE FROM users WHERE id_user=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
    
    // 6. GET BY ID
    public User getById(int id) {
        User user = null;
        String sql = "SELECT * FROM users WHERE id_user=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setIdUser(rs.getInt("id_user"));
                user.setUsername(rs.getString("username"));
                user.setRole(rs.getString("role"));
                user.setNamaLengkap(rs.getString("nama_lengkap"));
                user.setTelepon(rs.getString("telepon"));
                user.setAlamat(rs.getString("alamat"));
                user.setJenisKelamin(rs.getString("jenis_kelamin"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return user;
    }
}