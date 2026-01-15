package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import util.DBConnection;

public class DashboardDAO {

    public int getTotalPasien() {
        return getCount("pasien");
    }

    public int getTotalDokter() {
        return getCount("dokter");
    }

    public int getJadwalHariIni() {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM jadwal WHERE tanggal = CURRENT_DATE";

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }

    // helper
    private int getCount(String table) {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM " + table;

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }
}
