<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Entrevistas – RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="entrevista" scope="request"/>
<jsp:include page="/WEB-INF/views/cabecera.jsp"/>

<div class="page">

    <div class="page-header">
        <h1>Entrevistas</h1>
        <p>Programación y registro de entrevistas finales – Paso 5 del proceso</p>
    </div>

    <jsp:include page="/WEB-INF/views/accesorapido.jsp">
        <jsp:param name="paso" value="5"/>
    </jsp:include>

    <!-- TABLA -->
    <h2>Entrevistas Programadas</h2>

    <table border="1" width="100%">
        <thead>
        <tr>
            <th>#</th>
            <th>Postulante</th>
            <th>Convocatoria</th>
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

                <td>${e.postulante}</td>
                <td>${e.convocatoria}</td>
                <td>${e.entrevistador}</td>
                <td>${e.fecha}</td>
                <td>${e.hora}</td>
                <td>${e.modalidad}</td>
                <td>${e.estado}</td>

                <td>
                    <c:choose>
                        <c:when test="${not empty e.resultado}">
                            ${e.resultado}
                        </c:when>
                        <c:otherwise>-</c:otherwise>
                    </c:choose>
                </td>

                <td>
                    <a href="${pageContext.request.contextPath}/entrevista/eliminar?id=${e.id}"
                       onclick="return confirm('¿Eliminar entrevista?')">
                        Eliminar
                    </a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <br>

    <!-- PROGRAMAR ENTREVISTA -->
    <h2>Programar Nueva Entrevista</h2>

    <form action="${pageContext.request.contextPath}/entrevista/crear" method="post">

        <p>Postulante:
            <input type="text" name="postulante" placeholder="Nombre del postulante" required>
        </p>

        <p>Convocatoria:
            <input type="text" name="convocatoria" placeholder="Escribe la convocatoria" required>
        </p>

        <p>Entrevistador:
            <input type="text" name="entrevistador" required>
        </p>

        <p>Modalidad:
            <select name="modalidad">
                <option>Presencial</option>
                <option>Virtual</option>
            </select>
        </p>

        <p>Fecha:
            <input type="date" name="fecha" required>
        </p>

        <p>Hora:
            <input type="time" name="hora" required>
        </p>

        <p>Observaciones:</p>
        <textarea name="observaciones" rows="3"></textarea>

        <br><br>

        <button type="submit">Programar Entrevista</button>

    </form>

    <br>

    <!-- RESULTADO -->
    <h2>Registrar Resultado de Entrevista</h2>

    <form action="${pageContext.request.contextPath}/entrevista/resultado" method="post">

        <p>ID entrevista:
            <input type="text" name="id" required>
        </p>

        <p>Resultado:
            <select name="resultado" required>
                <option value="">Seleccione...</option>
                <option value="Aprobado">Aprobado</option>
                <option value="Rechazado">Rechazado</option>
                <option value="En espera">En espera</option>
            </select>
        </p>

        <p>Observaciones:</p>
        <textarea name="observaciones"></textarea>

        <br><br>

        <button type="submit">Guardar Resultado</button>

    </form>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>

</div>

</body>
</html>