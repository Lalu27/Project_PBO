package controller;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/pasien")
public class PasienController extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        // Cek Login & Role Admin
        if (session == null || session.getAttribute("userLogin") == null) {
            response.sendRedirect("login");
            return;
        }
        User admin = (User) session.getAttribute("userLogin");
        if (!"admin".equals(admin.getRole())) {
            response.sendRedirect("dashboard");
            return;
        }

        // Ambil data pasien
        List<User> listPasien = userDAO.getAllPasien();
        request.setAttribute("listPasien", listPasien);
        
        request.getRequestDispatcher("pasien.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String aksi = request.getParameter("aksi");
        
        if ("update".equals(aksi)) {
            User u = new User();
            u.setIdUser(Integer.parseInt(request.getParameter("id")));
            u.setNamaLengkap(request.getParameter("nama"));
            u.setJenisKelamin(request.getParameter("jk"));
            u.setTelepon(request.getParameter("telepon"));
            u.setAlamat(request.getParameter("alamat"));
            
            userDAO.updateProfil(u);
        } 
        else if ("hapus".equals(aksi)) {
            int id = Integer.parseInt(request.getParameter("id"));
            userDAO.delete(id);
        }
        
        response.sendRedirect("pasien");
    }
}