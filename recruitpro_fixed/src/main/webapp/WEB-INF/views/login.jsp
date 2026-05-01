<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RecruitPro &ndash; Acceso</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="login-page">
    <div class="login-card">
        <div class="brand-title">RecruitPro</div>
        <div class="brand-sub">Sistema de Reclutamiento</div>

        <form action="${pageContext.request.contextPath}/main" method="get">
            <div class="form-group">
                <label>Usuario</label>
                <input type="text" placeholder="usuario@recruitpro.pe" required>
            </div>
            <div class="form-group">
                <label>Contrase&ntilde;a</label>
                <input type="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required>
            </div>
            <button type="submit" class="btn btn-primary">Iniciar Sesi&oacute;n</button>
        </form>
    </div>
</body>
</html>
