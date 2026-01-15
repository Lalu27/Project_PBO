package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

// Filter ini HANYA untuk halaman khusus Admin
@WebFilter(urlPatterns = {
    "/dokter",
    "/pasien",
    "/booking_admin.jsp" // Tambahkan halaman JSP admin jika perlu
})
public class AdminFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        // Cek 1: Pastikan Session Ada (Safety Check)
        if (session == null || session.getAttribute("userLogin") == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Cek 2: Pastikan Role adalah Admin
        String role = (String) session.getAttribute("role");
        if (!"admin".equals(role)) {
            // Jika user biasa coba akses halaman admin, lempar ke dashboard
            res.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        chain.doFilter(request, response);
    }
}