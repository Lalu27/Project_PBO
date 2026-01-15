package controller;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Ambil input dari form modal register
        String uName = request.getParameter("username");
        String pass = request.getParameter("password");
        
        // 2. Masukkan ke object User
        User newUser = new User();
        newUser.setUsername(uName);
        newUser.setPassword(pass);
        newUser.setRole("user"); // <--- INI KUNCINYA (Set otomatis jadi "user")

        // 3. Panggil DAO untuk simpan
        UserDAO dao = new UserDAO();
        boolean sukses = dao.register(newUser);

        if (sukses) {
            // Jika berhasil, arahkan ke halaman login (atau landing page) dengan pesan sukses
            // Kita bisa redirect ke landing page agar mereka bisa Login ulang
            response.sendRedirect("index.jsp?status=registered");
        } else {
            // Jika gagal (misal username kembar), balikin ke landing page dengan error
            response.sendRedirect("index.jsp?status=gagal");
        }
    }
}