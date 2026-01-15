package controller;

import dao.DokterDAO;
import model.Dokter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/dokter")
public class DokterController extends HttpServlet {

    private DokterDAO dokterDAO = new DokterDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String aksi = request.getParameter("aksi");

        if (aksi == null) {
            // ================= LIST DOKTER =================
            List<Dokter> list = dokterDAO.getAll();
            request.setAttribute("listDokter", list);
            request.getRequestDispatcher("dokter.jsp").forward(request, response);

        } 
        else if (aksi.equals("tambah")) {
            // ================= FORM TAMBAH =================
            request.getRequestDispatcher("dokter_tambah.jsp").forward(request, response);

        } 
        else if (aksi.equals("edit")) {
            // ================= FORM EDIT =================
            int id = Integer.parseInt(request.getParameter("id"));
            Dokter dokter = dokterDAO.getById(id);

            request.setAttribute("dokter", dokter);
            request.getRequestDispatcher("dokter_edit.jsp").forward(request, response);

        } 
        else if (aksi.equals("hapus")) {
            // ================= HAPUS =================
            int id = Integer.parseInt(request.getParameter("id"));
            dokterDAO.delete(id);

            response.sendRedirect("dokter");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String aksi = request.getParameter("aksi");

        if ("simpan".equals(aksi)) {
            // ================= SIMPAN =================
            Dokter d = new Dokter();
            d.setNamaDokter(request.getParameter("nama"));
            d.setSpesialis(request.getParameter("spesialis"));
            d.setTelepon(request.getParameter("telepon"));

            dokterDAO.insert(d);

            response.sendRedirect("dokter");

        } 
        else if ("update".equals(aksi)) {
            // ================= UPDATE =================
            Dokter d = new Dokter();
            d.setIdDokter(Integer.parseInt(request.getParameter("id")));
            d.setNamaDokter(request.getParameter("nama"));
            d.setSpesialis(request.getParameter("spesialis"));
            d.setTelepon(request.getParameter("telepon"));

            dokterDAO.update(d);

            response.sendRedirect("dokter");
        }
    }
}
