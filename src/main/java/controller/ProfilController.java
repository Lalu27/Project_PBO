package controller;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/profil")
public class ProfilController extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userLogin") == null) {
            response.sendRedirect("login");
            return;
        }

        // Ambil data terbaru dari database untuk ditampilkan di form
        User currentUser = (User) session.getAttribute("userLogin");
        User freshUser = userDAO.getById(currentUser.getIdUser());
        
        request.setAttribute("user", freshUser);
        request.getRequestDispatcher("profil.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("userLogin");

        // 1. Ambil data dari form
        String nama = request.getParameter("nama");
        String jk = request.getParameter("jk");
        String telepon = request.getParameter("telepon");
        String alamat = request.getParameter("alamat");
        
        // 2. Set ke object User
        user.setNamaLengkap(nama);
        user.setJenisKelamin(jk);
        user.setTelepon(telepon);
        user.setAlamat(alamat);
        
        // 3. Update ke Database
        userDAO.updateProfil(user);
        
        // 4. Update Session (PENTING: Agar data di aplikasi langsung berubah)
        session.setAttribute("userLogin", user);
        
        // 5. Balik ke halaman profil dengan pesan sukses
        response.sendRedirect("profil?status=sukses");
    }
}