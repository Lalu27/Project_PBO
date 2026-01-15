package controller;

import dao.*;
import model.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/konsultasi")
public class KonsultasiController extends HttpServlet {
    private KonsultasiDAO konsultasiDAO = new KonsultasiDAO();
    private DokterDAO dokterDAO = new DokterDAO();
    private PesanDAO pesanDAO = new PesanDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("userLogin") : null);
        if (user == null) { response.sendRedirect("login.jsp"); return; }

        String role = user.getRole();
        String aksi = request.getParameter("aksi");

        if ("user".equalsIgnoreCase(role)) {
            if ("chat".equals(aksi)) {
                request.setAttribute("listKonsultasi", konsultasiDAO.getByUser(user.getIdUser()));
                loadChatContent(request);
                request.getRequestDispatcher("konsultasi_chat.jsp").forward(request, response);
            } else {
                request.setAttribute("listDokter", dokterDAO.getAll());
                request.getRequestDispatcher("konsultasi_tambah.jsp").forward(request, response);
            }
        } else {
            // Role Dokter atau Admin
            List<Konsultasi> list = "dokter".equalsIgnoreCase(role) ? 
                                    konsultasiDAO.getByDokter(user.getIdUser()) : konsultasiDAO.getAll();
            request.setAttribute("listKonsultasi", list);
            loadChatContent(request);
            request.getRequestDispatcher("konsultasi_chat.jsp").forward(request, response);
        }
    }

    private void loadChatContent(HttpServletRequest request) {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            request.setAttribute("listPesan", pesanDAO.getPesanByKonsultasi(id));
            request.setAttribute("selectedId", id);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("userLogin");
        String aksi = request.getParameter("aksi");

        if ("kirim_pesan".equals(aksi)) {
            int idKonsul = Integer.parseInt(request.getParameter("id_konsultasi"));
            Pesan p = new Pesan();
            p.setIdKonsultasi(idKonsul);
            p.setPengirim(user.getRole().equalsIgnoreCase("user") ? "pasien" : "dokter");
            p.setIsiPesan(request.getParameter("pesan"));
            pesanDAO.kirimPesan(p);
            response.sendRedirect("konsultasi?aksi=chat&id=" + idKonsul);
        } else if ("tambah".equals(aksi)) {
            int idDokter = Integer.parseInt(request.getParameter("idDokter"));
            int existingId = konsultasiDAO.getRoomId(user.getIdUser(), idDokter);
            if (existingId != -1) {
                response.sendRedirect("konsultasi?aksi=chat&id=" + existingId);
            } else {
                Konsultasi k = new Konsultasi();
                k.setIdUser(user.getIdUser());
                k.setIdDokter(idDokter);
                k.setKeluhan("Sesi chat baru");
                k.setTanggal(Date.valueOf(request.getParameter("tanggal")));
                int newId = konsultasiDAO.insert(k);
                response.sendRedirect("konsultasi?aksi=chat&id=" + newId);
            }
        }
    }
}