<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Redirection vers le paiement</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/modern.css" rel="stylesheet">
</head>
<body>
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="admin-card-modern card shadow-sm">
                <div class="card-body text-center">
                    <h5 class="mb-3 fw-bold">Redirection vers la page de paiement sÃ©curisÃ©e</h5>
                    <p class="text-muted small">
                        Vous allez Ãªtre redirigÃ© vers la plateforme de paiement sÃ©curisÃ©e pour rÃ©gler un montant de
                        <strong>${amount} DH</strong>.
                    </p>

                    <!-- Formulaire d'exemple vers CMI : Ã  remplacer par l'URL et les champs exacts fournis par CMI -->
                    <form id="cmiForm" method="post" action="https://cmi-gateway-url-sandbox">
                        <input type="hidden" name="amount" value="${amount}">
                        <input type="hidden" name="currency" value="${currency}">
                        <input type="hidden" name="oid" value="${orderId}">
                        <input type="hidden" name="clientid" value="${merchantId}">
                        <input type="hidden" name="okUrl" value="${redirectUrl}">
                        <input type="hidden" name="failUrl" value="${redirectUrl}">
                        <input type="hidden" name="hash" value="${hash}">

                        <button type="submit" class="btn btn-modern mt-3">
                            Continuer vers le paiement sÃ©curisÃ©
                        </button>
                    </form>

                    <script>
                        // Soumission automatique aprÃ¨s un court dÃ©lai
                        setTimeout(function () {
                            document.getElementById('cmiForm').submit();
                        }, 1500);
                    </script>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>


