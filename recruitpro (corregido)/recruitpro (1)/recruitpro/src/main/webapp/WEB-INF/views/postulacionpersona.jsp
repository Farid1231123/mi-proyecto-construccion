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
    <h1>Mis Postulaciones</h1>
    <table>
        <tr>
            <th>Puesto</th>
            <th>Empresa</th>
            <th>Fecha de postulacion</th>
            <th>Estado</th>
        </tr>
        <tr>
            <td>Asistente de Recursos</td>
            <td>CreativaDigital</td>
            <td>16/04/2026</td>
            <td>
                <a href="${pageContext.request.contextPath}/entrevista-persona">
                    Entrevista
                </a>
            </td>
        </tr>
        <tr>
            <td>Analista de Datos</td>
            <td>DatalSingPeru</td>
            <td>11/04/2026</td>
            <td>Rechazado</td>
        </tr>
        <tr>
            <td>Desarrollador Java</td>
            <td>GrupoPeople</td>
            <td>09/04/2026</td>
            <td>En revision</td>
        </tr>
        <tr>
            <td>Scrum Master</td>
            <td>AgilieTeanSAC</td>
            <td>10/04/2026</td>
            <td>Contratado</td>
        </tr>
    </table>

</div>

</body>
</html>