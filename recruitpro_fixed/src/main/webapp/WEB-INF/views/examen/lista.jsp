<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Ex&aacute;menes &ndash; RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="examen" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="page">
    <div class="page-header">
        <h1>Ex&aacute;menes y Pruebas</h1>
        <p>Registro de resultados de pruebas t&eacute;cnicas y psicol&oacute;gicas &mdash; Pasos 3 y 4</p>
    </div>

    <jsp:include page="/WEB-INF/views/pipeline.jsp">
        <jsp:param name="paso" value="3"/>
    </jsp:include>

    <!-- Examen Técnico -->
    <h2>Examen T&eacute;cnico</h2>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Postulante</th>
                <th>Puesto</th>
                <th>Fecha</th>
                <th>Puntaje</th>
                <th>Estado</th>
                <th>Evaluador</th>
                <th>Observaciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${tecnicos}" var="e" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${e.postulante.nombres} ${e.postulante.apellidos}</td>
                <td>${e.postulante.convocatoria.puesto}</td>
                <td>${e.fecha}</td>
                <td>
                    <c:choose>
                        <c:when test="${e.puntaje != null}">${e.puntaje} / 100</c:when>
                        <c:otherwise>&mdash;</c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${e.resultado == 'Aprobado'}">
                            <span class="badge badge-aprobado">Aprobado</span>
                        </c:when>
                        <c:when test="${e.resultado == 'Desaprobado'}">
                            <span class="badge badge-rechazado">Desaprobado</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-pendiente">${e.resultado}</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${e.evaluador}</td>
                <td>${e.observaciones}</td>
            </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Prueba Psicológica -->
    <h2>Prueba Psicol&oacute;gica</h2>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Postulante</th>
                <th>Puesto</th>
                <th>Fecha</th>
                <th>Resultado</th>
                <th>Evaluador</th>
                <th>Observaci&oacute;n</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${psicologicos}" var="e" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${e.postulante.nombres} ${e.postulante.apellidos}</td>
                <td>${e.postulante.convocatoria.puesto}</td>
                <td>${e.fecha}</td>
                <td>
                    <c:choose>
                        <c:when test="${e.resultado == 'Apto'}">
                            <span class="badge badge-aprobado">Apto</span>
                        </c:when>
                        <c:when test="${e.resultado == 'No apto'}">
                            <span class="badge badge-rechazado">No apto</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-pendiente">${e.resultado}</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${e.evaluador}</td>
                <td>${e.observaciones}</td>
            </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Registrar resultado -->
    <h2>Registrar Resultado de Examen</h2>
    <div class="card">
        <form action="${pageContext.request.contextPath}/examen/crear" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>Postulante</label>
                    <select name="idPostulante" required>
                        <option value="">Seleccione...</option>
                        <c:forEach items="${postulantes}" var="p">
                            <option value="${p.id}">${p.nombres} ${p.apellidos}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>Tipo de examen</label>
                    <select name="tipo" required>
                        <option>Examen T&eacute;cnico</option>
                        <option>Prueba Psicol&oacute;gica</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Fecha de aplicaci&oacute;n</label>
                    <input type="date" name="fecha" required>
                </div>
                <div class="form-group">
                    <label>Puntaje obtenido (0&ndash;100)</label>
                    <input type="number" name="puntaje" placeholder="Ej: 75" min="0" max="100">
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Resultado</label>
                    <select name="resultado" required>
                        <option>Aprobado</option>
                        <option>Desaprobado</option>
                        <option>Apto</option>
                        <option>No apto</option>
                        <option>Pendiente</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Evaluador</label>
                    <input type="text" name="evaluador" placeholder="Nombre del evaluador">
                </div>
            </div>
            <div class="form-group">
                <label>Observaciones</label>
                <textarea name="observaciones" rows="3" placeholder="Notas del evaluador..."></textarea>
            </div>
            <button type="submit" class="btn btn-primary">Guardar Resultado</button>
        </form>
    </div>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>
</div>

</body>
</html>
