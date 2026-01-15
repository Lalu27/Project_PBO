package controller;

import dao.UserDAO;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(username, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("userLogin", user);
            session.setAttribute("role", user.getRole());

            if ("admin".equals(user.getRole()) || "dokter".equals(user.getRole())) {
                resp.sendRedirect("dashboard");
            } else {
                resp.sendRedirect("index"); // Kembali ke landing page sebagai pasien
            }
        } else {
            // JIKA GAGAL: Redirect kembali ke index dengan parameter error
            resp.sendRedirect("index?auth=failed");
        }
    }
}

