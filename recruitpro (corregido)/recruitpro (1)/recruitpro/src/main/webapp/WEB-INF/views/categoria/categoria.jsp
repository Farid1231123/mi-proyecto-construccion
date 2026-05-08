<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Categorías – RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="categoria" scope="request"/>
<jsp:include page="/WEB-INF/views/cabecera.jsp"/>

<div class="page">

    <div class="page-header">
        <h1>Categorías de Puestos</h1>
        <p>Administración de categorías del sistema</p>
    </div>

    <!-- LISTA -->
    <h2>Categorías Registradas</h2>

    <table border="1" width="100%">
        <thead>
        <tr>
            <th>#</th>
            <th>Nombre</th>
            <th>Acciones</th>
        </tr>
        </thead>

        <tbody>
        <c:forEach items="${categorias}" var="cat" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${cat.nombre}</td>

                <td>
                    <a href="${pageContext.request.contextPath}/categoria/editar?id=${cat.id}">
                        Editar
                    </a>

                    |

                    <a href="${pageContext.request.contextPath}/categoria/eliminar?id=${cat.id}"
                       onclick="return confirm('¿Eliminar categoría ${cat.nombre}?')">
                        Eliminar
                    </a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <br>

    <!-- FORMULARIO -->
    <h2>
        <c:choose>
            <c:when test="${editando}">Editar Categoría</c:when>
            <c:otherwise>Nueva Categoría</c:otherwise>
        </c:choose>
    </h2>

    <div class="card">

        <c:choose>

        <c:when test="${editando}">
        <form action="${pageContext.request.contextPath}/categoria/actualizar" method="post">
            <input type="hidden" name="id" value="${categoriaForm.id}">
            </c:when>

            <c:otherwise>
            <form action="${pageContext.request.contextPath}/categoria/crear" method="post">
                </c:otherwise>

                </c:choose>

                <p>
                    Nombre:
                    <input type="text" name="nombre"
                           value="${categoriaForm.nombre}"
                           placeholder="Ej: Tecnología, Diseño, RRHH"
                           required>
                </p>

                <button type="submit">
                    <c:choose>
                        <c:when test="${editando}">Guardar Cambios</c:when>
                        <c:otherwise>Agregar Categoría</c:otherwise>
                    </c:choose>
                </button>

            </form>

    </div>

    <br>



    <jsp:include page="/WEB-INF/views/footer.jsp"/>

</div>

</body>
</html>