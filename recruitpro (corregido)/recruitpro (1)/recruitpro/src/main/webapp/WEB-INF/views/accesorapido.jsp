<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    int pasoActual = 0;
    String pasoParam = request.getParameter("paso");
    if (pasoParam != null) pasoActual = Integer.parseInt(pasoParam);
%>
<div class="pipeline">
    <% for (int i = 1; i <= 4; i++) {
        String[] etiquetas = {"", "Convocatoria", "Registro CV",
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