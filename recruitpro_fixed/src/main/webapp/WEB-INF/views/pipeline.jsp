<%-- 
    Uso: <jsp:include page="/WEB-INF/views/pipeline.jsp">
           <jsp:param name="paso" value="2"/>
         </jsp:include>
    paso: 1=Convocatoria, 2=Registro CV, 3=Examen Técnico,
          4=Prueba Psicológica, 5=Entrevista, 6=Resultado
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    int pasoActual = 0;
    String pasoParam = request.getParameter("paso");
    if (pasoParam != null) pasoActual = Integer.parseInt(pasoParam);
%>
<div class="pipeline">
    <% for (int i = 1; i <= 6; i++) {
        String[] etiquetas = {"", "Convocatoria", "Registro CV",
                              "Examen T\u00e9cnico", "Prueba Psicol\u00f3gica",
                              "Entrevista", "Resultado"};
        String css = "";
        if (i < pasoActual)      css = "done";
        else if (i == pasoActual) css = "active";
    %>
    <div class="pipeline-step <%= css %>">
        <span class="step-num"><%= i %></span>
        <%= etiquetas[i] %>
    </div>
    <% } %>
</div>
