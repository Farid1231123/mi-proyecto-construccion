<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.*" %>

<%
    // ====== LISTA EN MEMORIA (SIN BD) ======
    List<Map<String, String>> lista =
            (List<Map<String, String>>) session.getAttribute("convocatorias");

    if (lista == null) {
        lista = new ArrayList<>();

        Map<String, String> c1 = new HashMap<>();
        c1.put("id", "1");
        c1.put("puesto", "Desarrollador Java");
        c1.put("empresa", "Tech Solutions");
        c1.put("modalidad", "Remoto");
        c1.put("vacantes", "3");
        c1.put("estado", "Activa");

        Map<String, String> c2 = new HashMap<>();
        c2.put("id", "2");
        c2.put("puesto", "Diseñador UI/UX");
        c2.put("empresa", "Creativa Studio");
        c2.put("modalidad", "Presencial");
        c2.put("vacantes", "2");
        c2.put("estado", "Activa");

        lista.add(c1);
        lista.add(c2);

        session.setAttribute("convocatorias", lista);
    }

    // ====== ELIMINAR (JSP - RESTAURADO) ======
    String eliminarId = request.getParameter("eliminar");
    if (eliminarId != null) {
        lista.removeIf(c -> c.get("id").equals(eliminarId));
        session.setAttribute("convocatorias", lista);
    }

    // ====== AGREGAR ======
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String puesto = request.getParameter("puesto");
        String empresa = request.getParameter("empresa");
        String modalidad = request.getParameter("modalidad");
        String vacantes = request.getParameter("vacantes");
        String estado = request.getParameter("estado");

        if (puesto != null && empresa != null) {
            Map<String, String> nuevo = new HashMap<>();
            nuevo.put("id", String.valueOf(lista.size() + 1));
            nuevo.put("puesto", puesto);
            nuevo.put("empresa", empresa);
            nuevo.put("modalidad", modalidad);
            nuevo.put("vacantes", vacantes);
            nuevo.put("estado", estado);

            lista.add(nuevo);
            session.setAttribute("convocatorias", lista);
        }
    }

    request.setAttribute("convocatorias", lista);
%>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/styles.css">

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Convocatorias – RecruitPro</title>
</head>
<body>

<c:set var="paginaActiva" value="convocatoria" scope="request"/>
<jsp:include page="/WEB-INF/views/cabecera.jsp"/>

<div class="page">
    <div class="page-header">
        <h1>Convocatorias</h1>
        <p>Gestión de puestos disponibles — Paso 1 del proceso</p>
    </div>

    <jsp:include page="/WEB-INF/views/accesorapido.jsp">
        <jsp:param name="paso" value="1"/>
    </jsp:include>

    <!-- TABLA -->
    <h2>Convocatorias Registradas</h2>

    <table border="1">
        <tr>
            <th>ID</th>
            <th>Puesto</th>
            <th>Empresa</th>
            <th>Modalidad</th>
            <th>Vacantes</th>
            <th>Estado</th>
            <th>Acciones</th>
        </tr>

        <c:forEach items="${convocatorias}" var="c">
            <tr>
                <td>${c.id}</td>
                <td>${c.puesto}</td>
                <td>${c.empresa}</td>
                <td>${c.modalidad}</td>
                <td>${c.vacantes}</td>
                <td>${c.estado}</td>

                <td>
                    <!-- VER POSTULANTES -->
                    <a href="${pageContext.request.contextPath}/postulante">
                        Ver postulantes
                    </a>
                    |

                    <!-- ELIMINAR (JSP FUNCIONAL) -->
                    <a href="/eliminar?id=${c.id}">
                        Eliminar
                    </a>
                </td>
            </tr>
        </c:forEach>

    </table>

    <!-- FORMULARIO -->
    <h2>Nueva Convocatoria</h2>

    <div class="card">
        <form method="post">

            <div class="form-group">
                <label>Puesto</label>
                <input type="text" name="puesto" placeholder="Puesto" required>
            </div>

            <div class="form-group">
                <label>Empresa</label>
                <input type="text" name="empresa" placeholder="Empresa" required>
            </div>

            <div class="form-group">
                <label>Modalidad</label>
                <select name="modalidad">
                    <option>Presencial</option>
                    <option>Remoto</option>
                    <option>Híbrido</option>
                </select>
            </div>

            <div class="form-group">
                <label>Vacantes</label>
                <input type="number" name="vacantes" placeholder="Vacantes" required>
            </div>

            <div class="form-group">
                <label>Estado</label>
                <select name="estado">
                    <option>Activa</option>
                    <option>Cerrada</option>
                </select>
            </div>

            <button type="submit" class="btn btn-primary">
                Publicar Convocatoria
            </button>

        </form>
    </div>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>
</div>

</body>
</html>