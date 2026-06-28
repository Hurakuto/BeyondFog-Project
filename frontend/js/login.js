document.getElementById('loginForm').addEventListener('submit', async function (e) {
    e.preventDefault();

    const email = document.getElementById('email').value;
    const password = document.getElementById('password').value;
    const submitBtn = document.getElementById('submitBtn');
    const errorMsg = document.getElementById('error-message');
    const successMsg = document.getElementById('success-message');

    // Réinitialiser les messages
    errorMsg.classList.add('hidden');
    successMsg.classList.add('hidden');
    submitBtn.disabled = true;
    submitBtn.textContent = 'Connexion...';

    try {
        const basePath = window.location.pathname.substring(0, window.location.pathname.indexOf('/login'));
        const apiUrl = basePath + '/api/auth/login';

        const response = await fetch(apiUrl, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            credentials: 'include',
            body: JSON.stringify({ email, password })
        });

        const data = await response.json();

        if (response.ok) {
            successMsg.textContent = 'Connexion réussie. Redirection...';
            successMsg.classList.remove('hidden');
            setTimeout(() => {
                window.location.href = basePath + '/';
            }, 1000);
        } else {
            if (data.require_verification) {
                successMsg.textContent = 'Redirection vers la page de vérification...';
                successMsg.classList.remove('hidden');
                setTimeout(() => {
                    window.location.href = basePath + '/verify?email=' + encodeURIComponent(email);
                }, 1500);
            } else {
                errorMsg.textContent = data.error || data.message || 'Identifiants incorrects.';
                errorMsg.classList.remove('hidden');
                submitBtn.disabled = false;
                submitBtn.textContent = 'Se connecter';
            }
        }
    } catch (error) {
        console.error('Erreur:', error);
        errorMsg.textContent = 'Impossible de contacter le serveur.';
        errorMsg.classList.remove('hidden');
        submitBtn.disabled = false;
        submitBtn.textContent = 'Se connecter';
    }
});
