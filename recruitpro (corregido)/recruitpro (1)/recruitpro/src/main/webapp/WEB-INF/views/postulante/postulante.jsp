<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Postulantes – RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="postulante" scope="request"/>
<jsp:include page="/WEB-INF/views/cabecera.jsp"/>

<div class="page">

    <div class="page-header">
        <h1>Postulantes</h1>
        <p>Registro y seguimiento de hojas de vida – Paso 2 del proceso</p>
    </div>

    <jsp:include page="/WEB-INF/views/accesorapido.jsp">
        <jsp:param name="paso" value="2"/>
    </jsp:include>

    <!-- TABLA -->
    <h2>Postulantes Registrados</h2>

    <table border="1" width="100%">
        <thead>
        <tr>
            <th>#</th>
            <th>Nombre</th>
            <th>DNI</th>
            <th>Convocatoria</th>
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

                <!-- IMPORTANTE: ahora es STRING -->
                <td>${p.convocatoria}</td>

                <td>${p.nivelExperiencia}</td>

                <td>
                    <c:choose>
                        <c:when test="${p.estado == 'En exámenes'}">
                            <span>${p.estado}</span>
                        </c:when>
                        <c:when test="${p.estado == 'En entrevista'}">
                            <span>${p.estado}</span>
                        </c:when>
                        <c:when test="${p.estado == 'Rechazado'}">
                            <span>${p.estado}</span>
                        </c:when>
                        <c:otherwise>
                            <span>${p.estado}</span>
                        </c:otherwise>
                    </c:choose>
                </td>

                <td>
                    <a href="${pageContext.request.contextPath}/postulante/eliminar?id=${p.id}"
                       onclick="return confirm('¿Eliminar postulante ${p.nombres}?')">
                        Eliminar
                    </a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <br>

    <!-- FORMULARIO -->
    <h2>Registrar Nuevo Postulante</h2>

    <form action="${pageContext.request.contextPath}/postulante/crear" method="post">

        <p>Nombres:
            <input type="text" name="nombres" required>
        </p>

        <p>Apellidos:
            <input type="text" name="apellidos" required>
        </p>

        <p>DNI:
            <input type="text" name="dni" required maxlength="8">
        </p>

        <p>Correo:
            <input type="email" name="correo" required>
        </p>

        <p>Teléfono:
            <input type="text" name="telefono">
        </p>

        <p>Convocatoria:
            <input type="text" name="idConvocatoria" placeholder="Escribe la convocatoria" required>
        </p>

        <p>Experiencia:
            <select name="nivelExperiencia">
                <option>Sin experiencia</option>
                <option>Junior (0–2 años)</option>
                <option>Con experiencia (2+ años)</option>
            </select>
        </p>

        <p>Resumen:</p>
        <textarea name="resumen" rows="3"></textarea>

        <br><br>

        <button type="submit">Registrar Postulante</button>

    </form>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>

</div>

</body>
</html>
