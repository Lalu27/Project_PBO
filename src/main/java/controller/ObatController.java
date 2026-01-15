package controller;

import dao.ObatDAO;
import model.Obat;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/obat")
public class ObatController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Cek Login Pasien
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userLogin") == null) {
            response.sendRedirect("login");
            return;
        }

        ObatDAO dao = new ObatDAO();
        String keyword = request.getParameter("cari");
        List<Obat> listObat;

        if (keyword != null && !keyword.trim().isEmpty()) {
            // Jika user mengetik pencarian
            listObat = dao.cariObat(keyword);
        } else {
            // Tampilan awal (tampilkan semua atau kosongkan saja)
            listObat = dao.getAll();
        }

        request.setAttribute("listObat", listObat);
        request.getRequestDispatcher("obat.jsp").forward(request, response);
    }
}