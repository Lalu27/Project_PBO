package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet({"/", "/index"})
public class IndexController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Cek apakah user sudah login
        HttpSession session = request.getSession(false);

        if (session != null && session.getAttribute("userLogin") != null) {
            // Sudah login → ke dashboard
            response.sendRedirect("dashboard");
            return;
        }

        // Belum login → tampilkan landing page
        request.getRequestDispatcher("index.jsp")
               .forward(request, response);
    }
}
