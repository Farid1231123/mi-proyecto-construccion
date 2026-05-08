<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<header class="nav-container">
    <h1>RECRUITPRO</h1>

    <nav>
        <a href="${pageContext.request.contextPath}/">Inicio</a>
        <a href="${pageContext.request.contextPath}/convocatoria-persona">Convocatoria</a>
        <a href="${pageContext.request.contextPath}/postulacionpersona">Mis Postulaciones</a>
        <a href="${pageContext.request.contextPath}/entrevista-persona">Entrevistas</a>
        <a href="${pageContext.request.contextPath}/perfil">Mi Perfil</a>
        <a href="${pageContext.request.contextPath}/login" class="nav-salir">Salir</a>
    </nav>
</header>
<div class="accesorapido">
    <h1> Entrevistas programadas </h1>
    <table>
        <tr>
            <th>#</th>
            <th>Empresa</th>
            <th>Puesto</th>
            <th>Fecha</th>
            <th>Modalidad</th>
            <th>Estado</th>
        </tr>
        <tr>
            <td>1</td>
            <td>CreativaDigital</td>
            <td>Asistente de Recursos</td>
            <td>18/04/2026</td>
            <td>Virtual</td>
            <td>Pendiente</td>
        </tr>
    </table>

</div>


</body>
</html>