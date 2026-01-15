package controller;

import dao.JadwalDAO;
import model.Jadwal;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/jadwal")
public class JadwalController extends HttpServlet {
    private JadwalDAO jadwalDAO = new JadwalDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("userLogin") : null);

        if (user == null || (!"admin".equalsIgnoreCase(user.getRole()) && !"dokter".equalsIgnoreCase(user.getRole()))) {
            response.sendRedirect("dashboard");
            return;
        }

        String aksi = request.getParameter("aksi");
        if ("hapus".equals(aksi)) {
            int id = Integer.parseInt(request.getParameter("id"));
            jadwalDAO.delete(id);
            response.sendRedirect("jadwal?status=deleted");
            return;
        }

        List<Jadwal> list;
        if ("admin".equalsIgnoreCase(user.getRole())) {
            list = jadwalDAO.getAll(); 
        } else {
            // Kita ambil jadwal berdasarkan idUser (untuk Gunawan idUser = 9)
            list = jadwalDAO.getByDokter(user.getIdUser()); 
        }

        request.setAttribute("listJadwal", list);
        request.getRequestDispatcher("jadwal.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("userLogin") : null);

        try {
            Jadwal j = new Jadwal();
            j.setHari(request.getParameter("hari"));
            j.setJamMulai(request.getParameter("jam_mulai"));
            j.setJamSelesai(request.getParameter("jam_selesai"));

            boolean success;
            if ("admin".equalsIgnoreCase(user.getRole())) {
                int idUserTerpilih = Integer.parseInt(request.getParameter("id_user_dokter"));
                success = jadwalDAO.insert(j, idUserTerpilih);
            } else {
                // Dokter menggunakan idUser dari session (Gunawan = 9)
                success = jadwalDAO.insert(j, user.getIdUser());
            }
            
            response.sendRedirect("jadwal?status=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("jadwal?status=error");
        }
    }
}