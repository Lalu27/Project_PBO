package controller;

import util.DBConnection;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/dashboard")
public class DashboardController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userLogin") == null) {
            response.sendRedirect("login");
            return;
        }

        User user = (User) session.getAttribute("userLogin");
        
        try (Connection c = DBConnection.getConnection()) {
            
            // === DATA UNTUK ADMIN ===
            if ("admin".equals(user.getRole())) {
                // Hitung Total Pasien
                request.setAttribute("totalPasien", getCount(c, "SELECT COUNT(*) FROM users WHERE role='user'"));
                // Hitung Total Dokter
                request.setAttribute("totalDokter", getCount(c, "SELECT COUNT(*) FROM dokter"));
                // Hitung Konsultasi Belum Dijawab
                request.setAttribute("konsulPending", getCount(c, "SELECT COUNT(*) FROM konsultasi WHERE status='Menunggu'"));
                // Hitung Booking Pending
                request.setAttribute("bookingSetuju", getCount(c, "SELECT COUNT(*) FROM booking WHERE status='Disetujui'"));
            } 
            
            // === DATA UNTUK PASIEN ===
            else if ("user".equals(user.getRole())) {
                int id = user.getIdUser();
                // Booking Saya (Total)
                request.setAttribute("myBooking", getCount(c, "SELECT COUNT(*) FROM booking WHERE id_user=" + id));
                // Konsultasi Saya (Total)
                request.setAttribute("myKonsul", getCount(c, "SELECT COUNT(*) FROM konsultasi WHERE id_user=" + id));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }

    // Helper method untuk mengambil jumlah data (Count)
    private int getCount(Connection c, String sql) {
        try (Statement s = c.createStatement(); ResultSet rs = s.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }
}