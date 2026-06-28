document.addEventListener('DOMContentLoaded', async () => {
    const profileForm = document.getElementById('profileForm');
    const securityForm = document.getElementById('securityForm');
    const notificationsForm = document.getElementById('notificationsForm');
    const privacyForm = document.getElementById('privacyForm');
    const deleteAccountBtn = document.getElementById('deleteAccountBtn');

    // Charger le profil
    await loadProfile();

    // Profile Form Submit
    profileForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        
        const data = {
            username: document.getElementById('username').value,
            email: document.getElementById('email').value,
            bio: document.getElementById('bio').value,
            avatar: document.getElementById('avatar').value
        };

        try {
            const response = await fetch(basePath + '/api/user/profile', {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json'
                },
                credentials: 'include',
                body: JSON.stringify(data)
            });

            const result = await response.json();

            if (!response.ok) {
                showAlert('danger', result.error || 'Erreur lors de la mise à jour');
                return;
            }

            showAlert('success', result.message || 'Profil mis à jour avec succès');
            await loadProfile();
        } catch (error) {
            showAlert('danger', 'Erreur : ' + error.message);
        }
    });

    // Security Form Submit
    securityForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        
        const newPassword = document.getElementById('newPassword').value;
        const confirmPassword = document.getElementById('confirmPassword').value;

        if (newPassword !== confirmPassword) {
            showAlert('danger', 'Les mots de passe ne correspondent pas');
            return;
        }

        const data = {
            password: newPassword
        };

        try {
            const response = await fetch(basePath + '/api/user/profile', {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json'
                },
                credentials: 'include',
                body: JSON.stringify(data)
            });

            const result = await response.json();

            if (!response.ok) {
                showAlert('danger', result.error || 'Erreur lors de la mise à jour');
                return;
            }

            showAlert('success', 'Mot de passe mis à jour avec succès');
            securityForm.reset();
        } catch (error) {
            showAlert('danger', 'Erreur : ' + error.message);
        }
    });

    // Delete Account
    deleteAccountBtn.addEventListener('click', async () => {
        if (confirm('Êtes-vous sûr ? Cette action est irréversible.')) {
            try {
                const response = await fetch(basePath + '/api/user/delete', {
                    method: 'DELETE',
                    credentials: 'include'
                });

                const result = await response.json();

                if (!response.ok) {
                    showAlert('danger', result.error || 'Erreur lors de la suppression');
                    return;
                }

                alert('Votre compte a été supprimé.');
                window.location.href = basePath + '/';
            } catch (error) {
                showAlert('danger', 'Erreur réseau : ' + error.message);
            }
        }
    });

    // Load Profile Data
    async function loadProfile() {
        try {
            const response = await fetch(basePath + '/api/user/profile', {
                method: 'GET',
                credentials: 'include'
            });

            const result = await response.json();

            if (!response.ok) {
                showAlert('danger', 'Erreur lors du chargement du profil');
                return;
            }

            const user = result.user;
            document.getElementById('username').value = user.username || '';
            document.getElementById('email').value = user.email || '';
            document.getElementById('bio').value = user.bio || '';
            document.getElementById('avatar').value = user.avatar || '';
        } catch (error) {
            showAlert('danger', 'Erreur : ' + error.message);
        }
    }

    function showAlert(type, message) {
        const alert = document.createElement('div');
        alert.className = `alert alert-${type} alert-dismissible fade show`;
        alert.role = 'alert';
        alert.innerHTML = `
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        `;
        
        const container = document.querySelector('main');
        container.insertBefore(alert, container.firstChild);

        setTimeout(() => {
            alert.remove();
        }, 5000);
    }
});
