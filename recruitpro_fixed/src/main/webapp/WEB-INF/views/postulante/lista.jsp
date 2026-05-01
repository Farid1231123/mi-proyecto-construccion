<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Postulantes &ndash; RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="postulante" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="page">
    <div class="page-header">
        <h1>Postulantes</h1>
        <p>Registro y seguimiento de hojas de vida &mdash; Paso 2 del proceso</p>
    </div>

    <jsp:include page="/WEB-INF/views/pipeline.jsp">
        <jsp:param name="paso" value="2"/>
    </jsp:include>

    <!-- Tabla -->
    <h2>Postulantes Registrados</h2>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Nombre</th>
                <th>DNI</th>
                <th>Puesto</th>
                <th>Experiencia</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${postulantes}" var="p" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${p.nombres} ${p.apellidos}</td>
                <td>${p.dni}</td>
                <td>${p.convocatoria.puesto}</td>
                <td>${p.nivelExperiencia}</td>
                <td>
                    <c:choose>
                        <c:when test="${p.estado == 'En exámenes'}">
                            <span class="badge badge-proceso">${p.estado}</span>
                        </c:when>
                        <c:when test="${p.estado == 'En entrevista'}">
                            <span class="badge badge-aprobado">${p.estado}</span>
                        </c:when>
                        <c:when test="${p.estado == 'Rechazado'}">
                            <span class="badge badge-rechazado">${p.estado}</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-pendiente">${p.estado}</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td class="actions">
                    <a href="${pageContext.request.contextPath}/postulante/eliminar?id=${p.id}"
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('¿Eliminar postulante ${p.nombres}?')">Eliminar</a>
                </td>
            </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Formulario registro -->
    <h2>Registrar Nuevo Postulante</h2>
    <div class="card">
        <form action="${pageContext.request.contextPath}/postulante/crear" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>Nombres</label>
                    <input type="text" name="nombres" placeholder="Nombres completos" required>
                </div>
                <div class="form-group">
                    <label>Apellidos</label>
                    <input type="text" name="apellidos" placeholder="Apellidos completos" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>DNI</label>
                    <input type="text" name="dni" placeholder="N&deg; de documento" maxlength="8" required>
                </div>
                <div class="form-group">
                    <label>Correo electr&oacute;nico</label>
                    <input type="email" name="correo" placeholder="correo@ejemplo.com" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Tel&eacute;fono</label>
                    <input type="text" name="telefono" placeholder="+51 9XXXXXXXX">
                </div>
                <div class="form-group">
                    <label>Convocatoria a la que postula</label>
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
                    <label>Nivel de experiencia</label>
                    <select name="nivelExperiencia">
                        <option>Sin experiencia</option>
                        <option>Junior (0&ndash;2 a&ntilde;os)</option>
                        <option>Con experiencia (2+ a&ntilde;os)</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label>Resumen profesional</label>
                <textarea name="resumen" rows="3" placeholder="Breve descripci&oacute;n del candidato..."></textarea>
            </div>
            <button type="submit" class="btn btn-primary">Registrar Postulante</button>
        </form>
    </div>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>
</div>

</body>
</html>
