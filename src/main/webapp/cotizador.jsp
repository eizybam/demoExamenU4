<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Cotizador de Credito Automotriz</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
<div class="container mt-5">
  <h1 class="mb-4">Simulador de Credito Automotriz</h1>

  <c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
  </c:if>

  <form method="post" action="${pageContext.request.contextPath}/CotizadorServlet">

    <div class="mb-3">
      <label for="txtMonto" class="form-label">Monto del prestamo</label>
      <input type="number" step="any" name="txtMonto" class="form-control" id="txtMonto" required>
    </div>

    <div class="mb-3">
      <label for="comboPlazo" class="form-label">Plazo en meses</label>
      <select class="form-select" name="comboPlazo" id="comboPlazo" required>
        <option value="" disabled selected>Selecciona el plazo</option>
        <option value="12">12</option>
        <option value="24">24</option>
        <option value="36">36</option>
      </select>
    </div>

    <div class="mb-3">
      <label for="comboTipo" class="form-label">Tipo de cliente</label>
      <select class="form-select" name="comboTipo" id="comboTipo" required>
        <option value="" disabled selected>Selecciona el tipo</option>
        <option value="General">General</option>
        <option value="Preferente">Preferente</option>
      </select>
    </div>

    <button type="submit" class="btn btn-primary">Cotizar</button>
  </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>
