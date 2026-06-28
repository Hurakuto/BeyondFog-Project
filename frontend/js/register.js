document.getElementById('registerForm').addEventListener('submit', async function (e) {
    e.preventDefault();

    const username = document.getElementById('username').value;
    const email = document.getElementById('email').value;
    const password = document.getElementById('password').value;
    const submitBtn = document.getElementById('submitBtn');
    const errorMsg = document.getElementById('error-message');
    const successMsg = document.getElementById('success-message');

    // Réinitialiser les messages
    errorMsg.classList.add('hidden');
    successMsg.classList.add('hidden');
    submitBtn.disabled = true;
    submitBtn.textContent = 'Inscription en cours...';

    try {
        const basePath = window.location.pathname.substring(0, window.location.pathname.indexOf('/register'));
        const apiUrl = (basePath || '') + '/api/auth/register';

        const response = await fetch(apiUrl, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            credentials: "include",
            body: JSON.stringify({ username, email, password })
        });

        const data = await response.json();

        if (response.ok) {
            successMsg.textContent = data.message || 'Inscription réussie ! Vous allez être redirigé...';
            successMsg.classList.remove('hidden');
            setTimeout(() => {
                window.location.href = basePath + '/verify?email=' + encodeURIComponent(email);
            }, 1500);
        } else {
            errorMsg.textContent = data.error || data.message || 'Erreur lors de l\'inscription.';
            errorMsg.classList.remove('hidden');
            submitBtn.disabled = false;
            submitBtn.textContent = 'S\'inscrire';
        }
    } catch (error) {
        console.error('Erreur:', error);
        errorMsg.textContent = 'Impossible de contacter le serveur.';
        errorMsg.classList.remove('hidden');
        submitBtn.disabled = false;
        submitBtn.textContent = 'S\'inscrire';
    }
});
