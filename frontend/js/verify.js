// Récupérer l'email depuis l'URL
const urlParams = new URLSearchParams(window.location.search);
const emailParam = urlParams.get('email');

if (emailParam) {
    document.getElementById('email').value = emailParam;
    document.getElementById('displayEmail').textContent = emailParam;
} else {
    document.getElementById('displayEmail').textContent = "l'adresse email associée à votre compte";
    document.getElementById('emailGroup').classList.remove('hidden');
}

// Gérer le comportement des inputs pour le code
const inputs = document.querySelectorAll('.code-input');

inputs.forEach((input, index) => {
    // Passer au suivant si on tape un chiffre
    input.addEventListener('input', function (e) {
        // Ne garder que les chiffres
        this.value = this.value.replace(/[^0-9]/g, '');

        if (this.value !== '' && index < inputs.length - 1) {
            inputs[index + 1].focus();
        }
    });

    // Revenir en arrière avec Backspace
    input.addEventListener('keydown', function (e) {
        if (e.key === 'Backspace' && this.value === '' && index > 0) {
            inputs[index - 1].focus();
        }
    });

    // Coller le code complet
    input.addEventListener('paste', function (e) {
        e.preventDefault();
        const pastedData = e.clipboardData.getData('text').replace(/[^0-9]/g, '').slice(0, 6);

        if (pastedData) {
            for (let i = 0; i < pastedData.length; i++) {
                if (inputs[i]) {
                    inputs[i].value = pastedData[i];
                }
            }
            if (pastedData.length < 6) {
                inputs[pastedData.length].focus();
            } else {
                inputs[5].focus();
            }
        }
    });
});

document.getElementById('verifyForm').addEventListener('submit', async function (e) {
    e.preventDefault();

    let email = document.getElementById('email').value;
    if (!email) {
        email = document.getElementById('emailInput').value;
    }

    if (!email) {
        alert('Veuillez renseigner votre adresse email.');
        return;
    }

    // Assembler le code
    let code = '';
    inputs.forEach(input => { code += input.value; });

    if (code.length !== 6) {
        alert('Veuillez saisir les 6 chiffres du code.');
        return;
    }

    const submitBtn = document.getElementById('submitBtn');
    const errorMsg = document.getElementById('error-message');
    const successMsg = document.getElementById('success-message');

    errorMsg.classList.add('hidden');
    successMsg.classList.add('hidden');
    submitBtn.disabled = true;
    submitBtn.textContent = 'Vérification...';

    try {
        const basePath = window.location.pathname.substring(0, window.location.pathname.indexOf('/verify'));
        const apiUrl = (basePath || '') + '/api/auth/verify';

        const response = await fetch(apiUrl, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            credentials: "include",
            body: JSON.stringify({ email, code })
        });

        const data = await response.json();

        if (response.ok) {
            successMsg.textContent = data.message || 'Compte vérifié avec succès ! Redirection...';
            successMsg.classList.remove('hidden');

            setTimeout(() => {
                window.location.href = basePath + '/';
            }, 1500);
        } else {
            errorMsg.textContent = data.error || 'Code invalide.';
            errorMsg.classList.remove('hidden');
            submitBtn.disabled = false;
            submitBtn.textContent = 'Valider mon compte';
        }
    } catch (error) {
        console.error('Erreur:', error);
        errorMsg.textContent = 'Impossible de contacter le serveur.';
        errorMsg.classList.remove('hidden');
        submitBtn.disabled = false;
        submitBtn.textContent = 'Valider mon compte';
    }
});
