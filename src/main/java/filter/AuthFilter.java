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
        String path = req.getRequestURI(); 

        // DEBUG KHUSUS - Muncul di tab Apache Tomcat
        System.out.println(">>> FILTER CEK: " + path);

        if (session != null && session.getAttribute("userLogin") != null) {
            System.out.println(">>> FILTER: User login ditemukan, lanjut ke " + path);
            chain.doFilter(request, response); 
        } else {
            // Cek Whitelist: Halaman yang boleh diakses tanpa login
            if (path.contains("login") || path.contains("index") || 
                path.endsWith(".css") || path.endsWith(".js") || 
                path.endsWith(".png") || path.endsWith(".jpg")) {
                
                chain.doFilter(request, response);
            } else {
                System.out.println(">>> FILTER: Tidak ada session! Melempar ke index.");
                res.sendRedirect(req.getContextPath() + "/index.jsp?auth=failed");
            }
        }
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Bisa dikosongkan
    }

    @Override
    public void destroy() {
        // Bisa dikosongkan
    }
}