<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RecruitPro &ndash; Inicio</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="main" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="page">
    <div class="page-header">
        <h1>Panel Principal</h1>
        <p>Sistema de gesti&oacute;n de reclutamiento y selecci&oacute;n de personal</p>
    </div>

    <!-- Estadísticas rápidas -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-num">5</div>
            <div class="stat-label">Convocatorias activas</div>
        </div>
        <div class="stat-card">
            <div class="stat-num">23</div>
            <div class="stat-label">Postulantes registrados</div>
        </div>
        <div class="stat-card">
            <div class="stat-num">8</div>
            <div class="stat-label">En proceso de selecci&oacute;n</div>
        </div>
        <div class="stat-card">
            <div class="stat-num">3</div>
            <div class="stat-label">Entrevistas esta semana</div>
        </div>
    </div>

    <!-- Flujo del proceso -->
    <h2>Flujo del Proceso de Selecci&oacute;n</h2>
    <jsp:include page="/WEB-INF/views/pipeline.jsp">
        <jsp:param name="paso" value="0"/>
    </jsp:include>

    <!-- Accesos rápidos -->
    <h2>Accesos R&aacute;pidos</h2>
    <div class="card">
        <table>
            <thead>
                <tr>
                    <th>M&oacute;dulo</th>
                    <th>Descripci&oacute;n</th>
                    <th>Acci&oacute;n</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><strong>Convocatorias</strong></td>
                    <td>Publicar y gestionar puestos disponibles</td>
                    <td><a href="${pageContext.request.contextPath}/convocatoria/list"
                           class="btn btn-primary btn-sm">Ir</a></td>
                </tr>
                <tr>
                    <td><strong>Postulantes</strong></td>
                    <td>Registrar y revisar hojas de vida</td>
                    <td><a href="${pageContext.request.contextPath}/postulante/list"
                           class="btn btn-primary btn-sm">Ir</a></td>
                </tr>
                <tr>
                    <td><strong>Ex&aacute;menes</strong></td>
                    <td>Gestionar pruebas t&eacute;cnicas y psicol&oacute;gicas</td>
                    <td><a href="${pageContext.request.contextPath}/examen/list"
                           class="btn btn-primary btn-sm">Ir</a></td>
                </tr>
                <tr>
                    <td><strong>Entrevistas</strong></td>
                    <td>Programar y registrar entrevistas</td>
                    <td><a href="${pageContext.request.contextPath}/entrevista/list"
                           class="btn btn-primary btn-sm">Ir</a></td>
                </tr>
                <tr>
                    <td><strong>Categor&iacute;as</strong></td>
                    <td>Administrar categor&iacute;as de puestos</td>
                    <td><a href="${pageContext.request.contextPath}/categoria/list"
                           class="btn btn-primary btn-sm">Ir</a></td>
                </tr>
            </tbody>
        </table>
    </div>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>
</div>

</body>
</html>
