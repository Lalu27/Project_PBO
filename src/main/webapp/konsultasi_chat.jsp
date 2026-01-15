<%@page import="java.util.List"%>
<%@page import="model.Konsultasi"%>
<%@page import="model.Pesan"%>
<%@page import="model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    User user = (User) session.getAttribute("userLogin");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    
    // Cek Role: Apakah yang login Dokter (Admin) atau Pasien (User)?
    boolean isDokter = "admin".equalsIgnoreCase(user.getRole()) || "dokter".equalsIgnoreCase(user.getRole());    
    // Ambil Data dari Controller
    List<Konsultasi> listKonsul = (List<Konsultasi>) request.getAttribute("listKonsultasi");
    List<Pesan> listPesan = (List<Pesan>) request.getAttribute("listPesan");
    
    Integer selectedId = (Integer) request.getAttribute("selectedId");
    boolean isChatOpen = (selectedId != null);
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Live Chat - Klinik Sehat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
        body { background-color: #f0f2f5; font-family: 'Inter', sans-serif; height: 100vh; overflow: hidden; margin: 0; }
        .chat-layout { display: flex; height: 100vh; width: 100%; max-width: 1600px; margin: 0 auto; background: white; }
        
        /* SIDEBAR KIRI */
        .sidebar-chat { width: 350px; border-right: 1px solid #eef2f6; display: flex; flex-direction: column; background: white; }
        .sidebar-header { padding: 20px; border-bottom: 1px solid #eef2f6; display: flex; align-items: center; justify-content: space-between; height: 70px; }
        .contact-list { overflow-y: auto; flex: 1; }
        .contact-item { padding: 15px 20px; border-bottom: 1px solid #f9fafb; cursor: pointer; transition: 0.2s; display: flex; align-items: center; gap: 15px; text-decoration: none; color: inherit; }
        .contact-item:hover, .contact-item.active { background-color: #f1f5f9; border-left: 4px solid var(--bs-primary); }
        
        /* AREA CHAT KANAN */
        .chat-area { flex: 1; display: flex; flex-direction: column; background: #f8fafc; position: relative; }
        .chat-header { height: 70px; padding: 0 30px; background: white; border-bottom: 1px solid #eef2f6; display: flex; align-items: center; gap: 15px; box-shadow: 0 2px 5px rgba(0,0,0,0.02); }
        
        /* BUBBLES */
        .messages-container { flex: 1; padding: 30px; overflow-y: auto; display: flex; flex-direction: column; gap: 10px; }
        .bubble { max-width: 70%; padding: 10px 18px; border-radius: 18px; font-size: 0.95rem; line-height: 1.5; position: relative; word-wrap: break-word; }
        
        /* Posisi Bubble */
        .bubble.right { align-self: flex-end; background: #0061f2; color: white; border-bottom-right-radius: 4px; }
        .bubble.left { align-self: flex-start; background: white; color: #1e293b; border-bottom-left-radius: 4px; border: 1px solid #e2e8f0; }
        
        /* INPUT AREA */
        .input-area { padding: 20px; background: white; border-top: 1px solid #eef2f6; }
        .input-group-custom { background: #f1f5f9; border-radius: 30px; padding: 5px 20px; display: flex; align-items: center; gap: 10px; }
        .chat-input { border: none; background: transparent; flex: 1; padding: 10px 0; outline: none; }
    </style>
</head>
<body>

<div class="chat-layout">
    
    <div class="sidebar-chat">
        <div class="sidebar-header">
            <h5 class="fw-bold mb-0 text-primary">
                <i class="bi bi-chat-quote-fill me-2"></i> <%= isDokter ? "Pasien Masuk" : "Inbox Saya" %>
            </h5>
            <a href="dashboard" class="btn btn-sm btn-light rounded-circle"><i class="bi bi-x-lg"></i></a>
        </div>
        
        <div class="contact-list">
            <% if (!isDokter) { %>
            <div class="p-3">
                <a href="konsultasi?aksi=form_tambah" class="btn btn-primary w-100 rounded-pill shadow-sm">
                    <i class="bi bi-plus-lg me-2"></i> Konsultasi Baru
                </a>
            </div>
            <% } %>

            <% if (listKonsul != null) { 
                for (Konsultasi k : listKonsul) {
                    boolean isActive = (selectedId != null && selectedId == k.getIdKonsultasi());
                    
                    // --- LOGIKA PENTING: MENENTUKAN NAMA SIAPA YANG DITAMPILKAN ---
                    // Kalau saya Dokter -> Tampilkan Nama Pasien
                    // Kalau saya Pasien -> Tampilkan Nama Dokter
                    String namaTampil = isDokter ? k.getNamaPasien() : k.getNamaDokter();
                    String icon = isDokter ? "bi-person-circle" : "bi-heart-pulse-fill";
            %>
            <a href="konsultasi?aksi=chat&id=<%= k.getIdKonsultasi() %>" class="contact-item <%= isActive ? "active" : "" %>">
                <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex align-items-center justify-content-center" style="width: 45px; height: 45px;">
                    <i class="bi <%= icon %> fs-5"></i>
                </div>
                <div class="flex-grow-1 overflow-hidden">
                    <div class="d-flex justify-content-between">
                        <span class="fw-bold text-truncate">
                            <%= (namaTampil != null && !namaTampil.isEmpty()) ? namaTampil : "Pasien Tanpa Nama" %>
                        </span>
                        <span class="small text-muted" style="font-size: 0.7rem;"><%= k.getTanggal() %></span>
                    </div>
                    <div class="small text-muted text-truncate"><%= k.getKeluhan() %></div>
                </div>
            </a>
            <% } } else { %>
                <div class="p-4 text-center text-muted small">Belum ada data konsultasi.</div>
            <% } %>
        </div>
    </div>

    <div class="chat-area">
        <% if (isChatOpen) { %>
            <div class="chat-header">
                <div>
                    <h6 class="mb-0 fw-bold">Ruang Percakapan</h6>
                    <span class="badge bg-success bg-opacity-10 text-success" style="font-size: 0.7rem;">
                        <i class="bi bi-circle-fill me-1" style="font-size: 6px;"></i> Aktif
                    </span>
                </div>
            </div>

            <div class="messages-container" id="msgBox">
                <% if (listPesan != null) {
                    for (Pesan p : listPesan) {
                        
                        // --- LOGIKA BUBBLE KANAN/KIRI ---
                        // Tentukan Role Saya
                        String roleSaya = isDokter ? "dokter" : "pasien";
                        
                        // Apakah pesan ini dari Saya?
                        // (Misal: Saya Dokter, pesan dari Dokter -> Berarti dari saya -> Kanan)
                        boolean isMe = p.getPengirim().equalsIgnoreCase(roleSaya);
                        
                        String pos = isMe ? "right" : "left";
                %>
                <div class="bubble <%= pos %>">
                    <%= p.getIsiPesan() %>
                    <div class="text-end opacity-50 mt-1" style="font-size: 0.65rem;">
                        <%= p.getWaktu().toString().substring(11, 16) %>
                    </div>
                </div>
                <% } } %>
                
                <% if (listPesan == null || listPesan.isEmpty()) { %>
                    <div class="text-center text-muted mt-5">Belum ada pesan. Mulailah percakapan!</div>
                <% } %>
            </div>

            <div class="input-area">
                <form action="konsultasi" method="POST">
                    <input type="hidden" name="aksi" value="kirim_pesan">
                    <input type="hidden" name="id_konsultasi" value="<%= selectedId %>">
                    
                    <div class="input-group-custom">
                        <input type="text" name="pesan" class="chat-input" placeholder="Ketik pesan balasan..." autocomplete="off" required>
                        <button type="submit" class="btn btn-primary rounded-circle" style="width: 40px; height: 40px;">
                            <i class="bi bi-send-fill"></i>
                        </button>
                    </div>
                </form>
            </div>
        <% } else { %>
            <div class="d-flex flex-column align-items-center justify-content-center h-100 text-muted">
                <i class="bi bi-chat-left-dots display-1 mb-3 opacity-25"></i>
                <h5>Pilih pasien untuk mulai membalas</h5>
            </div>
        <% } %>
    </div>
</div>

<script>
    var msgBox = document.getElementById("msgBox");
    if(msgBox) msgBox.scrollTop = msgBox.scrollHeight;
</script>

</body>
</html>