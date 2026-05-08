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
    <h1>Convocatorias</h1>

    <table>
        <tr>
            <th>#</th>
            <th>Puesto</th>
            <th>Empresa</th>
            <th>Area</th>
            <th>Modalidad</th>
            <th>Vacantes</th>
            <th>Estado</th>
            <th>Accion</th>
        </tr>

        <tr>
            <td>1</td>
            <td>Desarrollador Java</td>
            <td>GrupoPeople</td>
            <td>Tecnologia</td>
            <td>Presencial</td>
            <td>3</td>
            <td>Activo</td>
            <td>
                <a href="${pageContext.request.contextPath}/postulacionpersona">Postular</a>
            </td>
        </tr>

        <tr>
            <td>2</td>
            <td>Analista de Datos</td>
            <td>DatalSingPeru</td>
            <td>Datos</td>
            <td>Hibrida</td>
            <td>5</td>
            <td>Activa</td>
            <td>
                <a href="${pageContext.request.contextPath}/postulacionpersona">Postular</a>
            </td>
        </tr>
        <tr>
            <td>3</td>
            <td>Asistente de Recursos</td>
            <td>CreativaDigital</td>
            <td>RRHH</td>
            <td>Presencial</td>
            <td>7</td>
            <td>Por Abrir</td>
            <td><a href="${pageContext.request.contextPath}/postulacionpersona">Postular</a></td>
        </tr>
        <tr>
            <td>4</td>
            <td>Scrum Master Junior</td>
            <td>AgilieTeanSAC</td>
            <td>Tecnologia</td>
            <td>Hibrida</td>
            <td>0</td>
            <td>Cerrado</td>
            <td><a href="${pageContext.request.contextPath}/postulacionpersona">Postular</a></td>
        </tr>
    </table>

</div>


</body>
</html>