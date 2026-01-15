package controller;

import dao.ArtikelDAO;
import model.Artikel;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/artikel")
public class ArtikelController extends HttpServlet {
    private ArtikelDAO artikelDAO = new ArtikelDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String aksi = request.getParameter("aksi");
        
        if ("tulis".equals(aksi)) {
            request.getRequestDispatcher("artikel_tambah.jsp").forward(request, response);
            
        } else if ("detail".equals(aksi)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Artikel art = artikelDAO.getById(id);
            request.setAttribute("artikel", art);
            request.getRequestDispatcher("artikel_detail.jsp").forward(request, response);
            
        } else if ("list".equals(aksi)) {
            List<Artikel> list = artikelDAO.getAll();
            request.setAttribute("listArtikel", list);
            request.getRequestDispatcher("artikel_list.jsp").forward(request, response);

        // --- TAMBAHKAN BLOK HAPUS DI SINI ---
        } else if ("hapus".equals(aksi)) {
            int id = Integer.parseInt(request.getParameter("id"));
            if (artikelDAO.delete(id)) {
                // Jika berhasil hapus, kembali ke list dengan status sukses
                response.sendRedirect("artikel?aksi=list&status=deleted");
            } else {
                // Jika gagal
                response.sendRedirect("artikel?aksi=list&status=error");
            }
        // ------------------------------------

        } else {
            List<Artikel> list = artikelDAO.getAll();
            request.setAttribute("listArtikel", list);
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userLogin");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String judul = request.getParameter("judul");
        String konten = request.getParameter("konten");
        String kategori = request.getParameter("kategori");

        Artikel art = new Artikel();
        art.setIdUserDokter(user.getIdUser());
        art.setJudul(judul);
        art.setKonten(konten);
        art.setKategori(kategori);

        if (artikelDAO.insert(art)) {
            response.sendRedirect("dashboard?status=artikel_sent");
        } else {
            response.sendRedirect("artikel?aksi=tulis&status=error");
        }
    }
}