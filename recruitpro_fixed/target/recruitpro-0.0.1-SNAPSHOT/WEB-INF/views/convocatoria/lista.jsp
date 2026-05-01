<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Convocatorias &ndash; RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="convocatoria" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="page">
    <div class="page-header">
        <h1>Convocatorias</h1>
        <p>Gesti&oacute;n de puestos disponibles &mdash; Paso 1 del proceso</p>
    </div>

    <jsp:include page="/WEB-INF/views/pipeline.jsp">
        <jsp:param name="paso" value="1"/>
    </jsp:include>

    <!-- Tabla -->
    <h2>Convocatorias Registradas</h2>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Puesto</th>
                <th>Empresa</th>
                <th>&Aacute;rea</th>
                <th>Modalidad</th>
                <th>Cierre</th>
                <th>Vacantes</th>
                <th>Estado</th>
                <th>Acci&oacute;n</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${convocatorias}" var="conv" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${conv.puesto}</td>
                <td>${conv.empresa}</td>
                <td>${conv.categoria.nombre}</td>
                <td>${conv.modalidad}</td>
                <td>${conv.fechaCierre}</td>
                <td>${conv.vacantes}</td>
                <td>
                    <c:choose>
                        <c:when test="${conv.estado == 'Activa'}">
                            <span class="badge badge-aprobado">Activa</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-pendiente">${conv.estado}</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td class="actions">
                    <a href="${pageContext.request.contextPath}/postulante/list"
                       class="btn btn-primary btn-sm">Ver postulantes</a>
                    <a href="${pageContext.request.contextPath}/convocatoria/eliminar?id=${conv.id}"
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('¿Eliminar esta convocatoria?')">Eliminar</a>
                </td>
            </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Formulario nueva convocatoria -->
    <h2>Nueva Convocatoria</h2>
    <div class="card">
        <form action="${pageContext.request.contextPath}/convocatoria/crear" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>Puesto</label>
                    <input type="text" name="puesto" placeholder="Nombre del puesto" required>
                </div>
                <div class="form-group">
                    <label>Empresa</label>
                    <input type="text" name="empresa" placeholder="Nombre de la empresa" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>&Aacute;rea / Categor&iacute;a</label>
                    <select name="idCategoria" required>
                        <option value="">Seleccione...</option>
                        <c:forEach items="${categorias}" var="cat">
                            <option value="${cat.id}">${cat.nombre}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>Modalidad</label>
                    <select name="modalidad" required>
                        <option>Presencial</option>
                        <option>Remoto</option>
                        <option>H&iacute;brido</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Fecha de cierre</label>
                    <input type="date" name="fechaCierre" required>
                </div>
                <div class="form-group">
                    <label>Vacantes</label>
                    <input type="number" name="vacantes" placeholder="N&deg; de vacantes" min="1" required>
                </div>
            </div>
            <div class="form-group">
                <label>Descripci&oacute;n del puesto</label>
                <textarea name="descripcion" rows="3"
                          placeholder="Requisitos, funciones, condiciones..."></textarea>
            </div>
            <div class="form-group">
                <label>Estado</label>
                <select name="estado">
                    <option>Activa</option>
                    <option>Por abrir</option>
                    <option>Cerrada</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary">Publicar Convocatoria</button>
        </form>
    </div>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>
</div>

</body>
</html>
