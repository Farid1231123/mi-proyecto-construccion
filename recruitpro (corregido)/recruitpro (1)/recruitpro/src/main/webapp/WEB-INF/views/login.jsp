<%@ page contentType="text/html; charset=UTF-8" %>

<%
    String tipo = request.getParameter("tipoUsuario");

    if (tipo != null) {
        if ("empresa".equals(tipo)) {
            request.getRequestDispatcher("/WEB-INF/views/mainEmpresa.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/WEB-INF/views/mainPersona.jsp").forward(request, response);
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RecruitPro – Acceso</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">

    <style>
        .opciones {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-bottom: 15px;
        }

        .btn-opcion {
            padding: 8px 15px;
            border: none;
            background-color: #ccc;
            cursor: pointer;
            border-radius: 5px;
        }

        .activo {
            background-color: #007bff;
            color: white;
        }

        #tituloLogin {
            text-align: center;
            margin-bottom: 10px;
            font-weight: bold;
        }
    </style>

    <script>
        function seleccionarTipo(tipo) {
            document.getElementById("tipoUsuario").value = tipo;

            document.getElementById("tituloLogin").innerText =
                tipo === "empresa" ? "Login Empresa" : "Login Persona";

            document.getElementById("btnPersona").classList.remove("activo");
            document.getElementById("btnEmpresa").classList.remove("activo");

            if (tipo === "empresa") {
                document.getElementById("btnEmpresa").classList.add("activo");
            } else {
                document.getElementById("btnPersona").classList.add("activo");
            }
        }

        window.onload = function() {
            seleccionarTipo("persona"); // por defecto
        }
    </script>
</head>

<body class="login-page">
<div class="login-card">
    <div class="brand-title">RecruitPro</div>
    <div class="brand-sub">Sistema de Reclutamiento</div>

    <!-- BOTONES ARRIBA -->
    <div class="opciones">
        <button type="button" id="btnPersona" class="btn-opcion"
                onclick="seleccionarTipo('persona')">
            Personas
        </button>

        <button type="button" id="btnEmpresa" class="btn-opcion"
                onclick="seleccionarTipo('empresa')">
            Empresas
        </button>
    </div>

    <!-- TITULO -->
    <div id="tituloLogin">Login Persona</div>

    <!-- FORMULARIO -->
    <form method="get">
        <input type="hidden" name="tipoUsuario" id="tipoUsuario">

        <div class="form-group">
            <label>Usuario</label>
            <input type="text" name="usuario" placeholder="usuario@recruitpro.pe" required>
        </div>

        <div class="form-group">
            <label>Contraseña</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="btn btn-primary">
            Iniciar Sesión
        </button>
    </form>
</div>
</body>
</html>