package dao;

import model.Obat;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ObatDAO {

    // Cari obat berdasarkan kata kunci gejala
    public List<Obat> cariObat(String keyword) {
        List<Obat> list = new ArrayList<>();
        // Menggunakan ILIKE agar tidak case-sensitive (khusus PostgreSQL)
        // %keyword% artinya mencari kata yang MENGANDUNG keyword tersebut
        String sql = "SELECT * FROM obat WHERE gejala_terkait ILIKE ?";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            
            ps.setString(1, "%" + keyword + "%"); // Tambahkan % di kiri kanan
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Obat o = new Obat();
                o.setIdObat(rs.getInt("id_obat"));
                o.setNamaObat(rs.getString("nama_obat"));
                o.setKegunaan(rs.getString("kegunaan"));
                o.setGejalaTerkait(rs.getString("gejala_terkait"));
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Ambil semua obat (Opsional, untuk tampilan awal)
    public List<Obat> getAll() {
        List<Obat> list = new ArrayList<>();
        String sql = "SELECT * FROM obat ORDER BY nama_obat ASC";
        try (Connection c = DBConnection.getConnection();
             Statement s = c.createStatement();
             ResultSet rs = s.executeQuery(sql)) {
            while (rs.next()) {
                Obat o = new Obat();
                o.setIdObat(rs.getInt("id_obat"));
                o.setNamaObat(rs.getString("nama_obat"));
                o.setKegunaan(rs.getString("kegunaan"));
                o.setGejalaTerkait(rs.getString("gejala_terkait"));
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}