<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Entrevistas &ndash; RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="entrevista" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="page">
    <div class="page-header">
        <h1>Entrevistas</h1>
        <p>Programaci&oacute;n y registro de entrevistas finales &mdash; Paso 5 del proceso</p>
    </div>

    <jsp:include page="/WEB-INF/views/pipeline.jsp">
        <jsp:param name="paso" value="5"/>
    </jsp:include>

    <div class="card" style="background:#eff6ff; border-color:#bfdbfe;">
        <strong>Criterio de acceso:</strong> Solo avanzan a entrevista los postulantes que
        aprobaron el examen t&eacute;cnico <strong>y</strong> la prueba psicol&oacute;gica.
    </div>

    <!-- Lista entrevistas -->
    <h2>Entrevistas Programadas</h2>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Postulante</th>
                <th>Puesto</th>
                <th>Entrevistador</th>
                <th>Fecha</th>
                <th>Hora</th>
                <th>Modalidad</th>
                <th>Estado</th>
                <th>Resultado</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${entrevistas}" var="e" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${e.postulante.nombres} ${e.postulante.apellidos}</td>
                <td>${e.convocatoria.puesto}</td>
                <td>${e.entrevistador}</td>
                <td>${e.fecha}</td>
                <td>${e.hora}</td>
                <td>${e.modalidad}</td>
                <td>
                    <c:choose>
                        <c:when test="${e.estado == 'Realizada'}">
                            <span class="badge badge-realizada">Realizada</span>
                        </c:when>
                        <c:when test="${e.estado == 'Cancelada'}">
                            <span class="badge badge-rechazado">Cancelada</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-pendiente">Pendiente</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:choose>
                        <c:when test="${not empty e.resultado}">${e.resultado}</c:when>
                        <c:otherwise>&mdash;</c:otherwise>
                    </c:choose>
                </td>
                <td class="actions">
                    <c:if test="${e.estado == 'Pendiente'}">
                        <a href="${pageContext.request.contextPath}/entrevista/cancelar?id=${e.id}"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Cancelar esta entrevista?')">Cancelar</a>
                    </c:if>
                </td>
            </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Registrar resultado -->
    <h2>Registrar Resultado de Entrevista</h2>
    <div class="card">
        <form action="${pageContext.request.contextPath}/entrevista/resultado" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>ID de entrevista</label>
                    <input type="number" name="id" placeholder="ID de la entrevista realizada" required>
                </div>
                <div class="form-group">
                    <label>Resultado final</label>
                    <select name="resultado" required>
                        <option>Aprobado &ndash; Contratar</option>
                        <option>En espera</option>
                        <option>No seleccionado</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>Observaciones del entrevistador</label>
                <textarea name="observaciones" rows="3"
                          placeholder="Evaluaci&oacute;n general del candidato..."></textarea>
            </div>
            <button type="submit" class="btn btn-success">Registrar Resultado Final</button>
        </form>
    </div>

    <!-- Programar nueva entrevista -->
    <h2>Programar Nueva Entrevista</h2>
    <div class="card">
        <form action="${pageContext.request.contextPath}/entrevista/crear" method="post">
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
                    <label>Convocatoria</label>
                    <select name="idConvocatoria" required>
                        <option value="">Seleccione...</option>
                        <c:forEach items="${convocatorias}" var="conv">
                            <option value="${conv.id}">${conv.puesto} &ndash; ${conv.empresa}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Entrevistador</label>
                    <input type="text" name="entrevistador" placeholder="Nombre del entrevistador" required>
                </div>
                <div class="form-group">
                    <label>Modalidad</label>
                    <select name="modalidad">
                        <option>Presencial</option>
                        <option>Virtual</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Fecha</label>
                    <input type="date" name="fecha" required>
                </div>
                <div class="form-group">
                    <label>Hora</label>
                    <input type="time" name="hora" required>
                </div>
            </div>
            <div class="form-group">
                <label>Observaciones previas</label>
                <textarea name="observaciones" rows="2"
                          placeholder="Notas antes de la entrevista..."></textarea>
            </div>
            <button type="submit" class="btn btn-primary">Programar Entrevista</button>
        </form>
    </div>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>
</div>

</body>
</html>
