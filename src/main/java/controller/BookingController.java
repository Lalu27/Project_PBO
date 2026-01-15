package controller;

import dao.BookingDAO;
import model.Booking;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/booking")
public class BookingController extends HttpServlet {
    private BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("userLogin") : null);
        
        if (user == null) {
            response.sendRedirect("index");
            return;
        }

        String role = user.getRole();
        String aksi = request.getParameter("aksi");
        String idParam = request.getParameter("id");

        // --- LOGIKA AKSI (APPROVE, REJECT, DELETE) KHUSUS DOKTER ---
        if ("dokter".equalsIgnoreCase(role) && aksi != null && idParam != null) {
            int id = Integer.parseInt(idParam);
            
            if ("approve".equals(aksi)) {
                bookingDAO.updateStatus(id, "Disetujui");
            } else if ("reject".equals(aksi)) {
                bookingDAO.updateStatus(id, "Ditolak");
            } else if ("delete".equals(aksi)) {
                bookingDAO.delete(id); // Menjalankan fungsi hapus
            }
            
            response.sendRedirect("booking");
            return;
        }

        // --- TAMPILAN HALAMAN BERDASARKAN ROLE ---
        if ("user".equalsIgnoreCase(role)) {
            // Pasien melihat booking miliknya
            request.setAttribute("listBooking", bookingDAO.getByUser(user.getIdUser()));
            request.getRequestDispatcher("booking.jsp").forward(request, response);
        } 
        else if ("admin".equalsIgnoreCase(role) || "dokter".equalsIgnoreCase(role)) {
            List<Booking> list;
            if ("dokter".equalsIgnoreCase(role)) {
                // Dokter melihat booking yang ditujukan padanya
                list = bookingDAO.getByDokter(user.getIdUser());
            } else {
                // Admin melihat semua monitoring
                list = bookingDAO.getAll();
            }
            
            request.setAttribute("listBooking", list);
            request.getRequestDispatcher("booking_admin.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("userLogin") : null);

        if (user == null || !"user".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("index");
            return;
        }

        try {
            int idJadwal = Integer.parseInt(request.getParameter("id_jadwal"));
            String tanggalDaftar = request.getParameter("tanggal_daftar"); 

            Booking newBooking = new Booking();
            newBooking.setIdUser(user.getIdUser());
            newBooking.setIdJadwal(idJadwal);
            newBooking.setTanggalDaftar(java.sql.Date.valueOf(tanggalDaftar));
            newBooking.setStatus("Menunggu"); 

            boolean success = bookingDAO.insert(newBooking);

            if (success) {
                response.sendRedirect("booking?status=success");
            } else {
                response.sendRedirect("booking?status=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("booking?status=error");
        }
    }
}