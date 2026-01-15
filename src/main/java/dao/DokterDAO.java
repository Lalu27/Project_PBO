package dao;

import model.Dokter;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DokterDAO {

    Connection conn = DBConnection.getConnection();

    // ================= GET ALL =================
    public List<Dokter> getAll() {
        List<Dokter> list = new ArrayList<>();
        String sql = "SELECT * FROM dokter ORDER BY id_dokter";

        try (Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Dokter d = new Dokter();
                d.setIdDokter(rs.getInt("id_dokter"));
                d.setNamaDokter(rs.getString("nama_dokter"));
                d.setSpesialis(rs.getString("spesialis"));
                d.setTelepon(rs.getString("telepon"));
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ================= INSERT =================
    public void insert(Dokter d) {
        String sql = "INSERT INTO dokter (nama_dokter, spesialis, telepon) VALUES (?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, d.getNamaDokter());
            ps.setString(2, d.getSpesialis());
            ps.setString(3, d.getTelepon());
            ps.executeUpdate(); 
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ================= GET BY ID =================
    public Dokter getById(int id) {
        Dokter d = null;
        String sql = "SELECT * FROM dokter WHERE id_dokter=?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                d = new Dokter();
                d.setIdDokter(rs.getInt("id_dokter"));
                d.setNamaDokter(rs.getString("nama_dokter"));
                d.setSpesialis(rs.getString("spesialis"));
                d.setTelepon(rs.getString("telepon"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return d;
    }

    // ================= UPDATE =================
    public void update(Dokter d) {
        String sql = "UPDATE dokter SET nama_dokter=?, spesialis=?, telepon=? WHERE id_dokter=?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, d.getNamaDokter());
            ps.setString(2, d.getSpesialis());
            ps.setString(3, d.getTelepon());
            ps.setInt(4, d.getIdDokter());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ================= DELETE =================
    public void delete(int id) {
        String sql = "DELETE FROM dokter WHERE id_dokter=?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
