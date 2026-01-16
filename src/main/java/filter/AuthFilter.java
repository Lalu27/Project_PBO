package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(urlPatterns = "/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        
        // Ambil path relatif (Contoh: /image/me.jpg)
        String path = req.getRequestURI().substring(req.getContextPath().length());

        // 1. Cek Login
        boolean isLoggedIn = (session != null && session.getAttribute("userLogin") != null);

        // 2. Daftar Pengecualian (Whitelist)
        // .toLowerCase() sangat penting agar .JPG (besar) tetap dianggap gambar
        boolean isPublic = path.equals("/") || 
                           path.equals("/index.jsp") || 
                           path.startsWith("/login") || 
                           path.startsWith("/register") ||
                           path.toLowerCase().contains("/image/") || // Meloloskan folder image
                           path.toLowerCase().endsWith(".css") || 
                           path.toLowerCase().endsWith(".js") ||
                           path.toLowerCase().endsWith(".jpg") || 
                           path.toLowerCase().endsWith(".jpeg") || 
                           path.toLowerCase().endsWith(".png");

        if (isLoggedIn || isPublic) {
            // Jika sudah login ATAU akses file publik, izinkan lewat
            chain.doFilter(request, response);
        } else {
            // Jika tidak keduanya, blokir dan lempar ke landing page
            res.sendRedirect(req.getContextPath() + "/index.jsp?auth=failed");
        }
    }

    @Override public void init(FilterConfig f) {}
    @Override public void destroy() {}
}