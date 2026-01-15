package dao;

import model.Pasien;
import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PasienDAO {

    // READ ALL
    public List<Pasien> getAllPasien() {
        List<Pasien> list = new ArrayList<>();
        String sql = "SELECT * FROM pasien ORDER BY id_pasien";

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {
            while (rs.next()) {
                Pasien p = new Pasien();
                p.setIdPasien(rs.getInt("id_pasien"));
                p.setNama(rs.getString("nama"));
                p.setAlamat(rs.getString("alamat"));
                p.setNoHp(rs.getString("no_hp"));
                p.setJenisKelamin(rs.getString("jenis_kelamin"));
                p.setTanggalLahir(rs.getDate("tanggal_lahir"));

                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // INSERT
    public void insertPasien(Pasien p) {
        String sql =
            "INSERT INTO pasien" +
            "(nama, alamat, no_hp, jenis_kelamin, tanggal_lahir)" +
            "VALUES (?, ?, ?, ?, ?)";

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql)
        ) {
            ps.setString(1, p.getNama());
            ps.setString(2, p.getAlamat());
            ps.setString(3, p.getNoHp());
            ps.setString(4, p.getJenisKelamin());
            ps.setDate(5, p.getTanggalLahir());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public Pasien getPasienById(int id) {
    Pasien p = null;
    String sql = "SELECT * FROM pasien WHERE id_pasien = ?";

    try (
        Connection c = DBConnection.getConnection();
        PreparedStatement ps = c.prepareStatement(sql)
    ) {
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            p = new Pasien();
            p.setIdPasien(rs.getInt("id_pasien"));
            p.setNama(rs.getString("nama"));
            p.setAlamat(rs.getString("alamat"));
            p.setNoHp(rs.getString("no_hp"));
            p.setJenisKelamin(rs.getString("jenis_kelamin"));
            p.setTanggalLahir(rs.getDate("tanggal_lahir"));
        }
        } catch (Exception e) {
            e.printStackTrace();
        }
    return p;
    }
    
    public void updatePasien(Pasien p) {
    String sql =
        "UPDATE pasien SET nama=?, alamat=?, no_hp=?, jenis_kelamin=?, tanggal_lahir=? " +
        "WHERE id_pasien=?";

    try (
        Connection c = DBConnection.getConnection();
        PreparedStatement ps = c.prepareStatement(sql)
    ) {
        ps.setString(1, p.getNama());
        ps.setString(2, p.getAlamat());
        ps.setString(3, p.getNoHp());
        ps.setString(4, p.getJenisKelamin());
        ps.setDate(5, p.getTanggalLahir());
        ps.setInt(6, p.getIdPasien());
        ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public boolean deletePasien(int id) {
        String sql = "DELETE FROM pasien WHERE id_pasien=?";

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql)
        ) {
            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("GAGAL HAPUS: Pasien masih dipakai di jadwal");
            return false;
        }
    }

}
