<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>

<%
    User user = (User) request.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Profil User</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5" style="max-width:600px">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0">Profil Saya</h5>
        </div>
        <div class="card-body">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <input type="text" name="username"
                           value="<%= user.getUsername() %>"
                           class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Role</label>
                    <input type="text"
                           value="<%= user.getRole() %>"
                           class="form-control" readonly>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password Baru</label>
                    <input type="password" name="password"
                           class="form-control"
                           placeholder="Kosongkan jika tidak ganti password">
                </div>

                <button class="btn btn-success w-100">
                    Simpan Perubahan
                </button>
            </form>
        </div>
    </div>
</div>

</body>
</html>
