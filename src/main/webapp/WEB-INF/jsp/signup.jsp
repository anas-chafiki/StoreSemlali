<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Inscription - Store Semlali</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/vendor/bootstrap-icons/font/bootstrap-icons.css">
    <link href="${pageContext.request.contextPath}/css/modern.css" rel="stylesheet">
</head>
<body class="auth-page">

<nav class="auth-nav-modern">
    <div class="container-fluid d-flex justify-content-between align-items-center">
        <a href="/home"><i class="bi bi-arrow-left me-2"></i>Store Semlali</a>
        <a href="/home">Accueil</a>
    </div>
</nav>

<div class="auth-wrapper-modern">
    <div class="auth-card-modern">
        <div class="auth-logo-modern">
            <img src="<c:url value='/image/logo.jpeg'/>" alt="Store Semlali" onerror="this.style.display='none'">
            <div class="auth-logo-text">
                <div>Store Semlali</div>
                <small>Boutique de vÃªtements</small>
            </div>
        </div>
        <h3>Inscription</h3>
        <p class="text-muted small mb-4">CrÃ©ez un compte pour commander et suivre vos achats.</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2">${error}</div>
        </c:if>

        <form method="post" action="/signup">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <div class="mb-3">
                <label class="form-label">Nom complet</label>
                <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0"><i class="bi bi-person"></i></span>
                    <input type="text" class="form-control border-start-0" name="fullname" placeholder="Votre nom" required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0"><i class="bi bi-envelope"></i></span>
                    <input type="email" class="form-control border-start-0" name="email" placeholder="votre@email.com" required>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Mot de passe</label>
                <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0"><i class="bi bi-lock"></i></span>
                    <input type="password" class="form-control border-start-0" name="password" placeholder="Mot de passe" required>
                </div>
                <div class="form-text small text-muted">Au moins 6 caractÃ¨res recommandÃ©s.</div>
            </div>
            <div class="mb-3">
                <label class="form-label">Confirmer le mot de passe</label>
                <div class="input-group">
                    <span class="input-group-text bg-transparent border-end-0"><i class="bi bi-shield-check"></i></span>
                    <input type="password" class="form-control border-start-0" name="confirmPassword" placeholder="Confirmez le mot de passe" required>
                </div>
            </div>
            <button type="submit" class="btn btn-primary w-100">CrÃ©er mon compte</button>
        </form>

        <p class="auth-footer-text mb-0 mt-4">
            DÃ©jÃ  un compte ? <a href="/login">Se connecter</a>
        </p>
    </div>
</div>

<script src="/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>

