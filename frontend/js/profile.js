let currentSelectedAvatar = 'dwight.png';

// Obtenir basePath globale si non défini
if (typeof basePath === 'undefined') {
    const pathParts = window.location.pathname.split('/');
    const beyondFogIndex = pathParts.indexOf('BeyondFog');
    window.basePath = beyondFogIndex !== -1 ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/') : '';
}

// Alerts helper
function showAlert(type, message) {
    const successBox = document.getElementById('alertSuccess');
    const errorBox = document.getElementById('alertError');

    successBox.style.display = 'none';
    errorBox.style.display = 'none';

    if (type === 'success') {
        successBox.textContent = message;
        successBox.style.display = 'block';
        window.scrollTo({ top: 0, behavior: 'smooth' });
        setTimeout(() => successBox.style.display = 'none', 5000);
    } else {
        errorBox.textContent = message;
        errorBox.style.display = 'block';
        window.scrollTo({ top: 0, behavior: 'smooth' });
        setTimeout(() => errorBox.style.display = 'none', 5000);
    }
}

// Fetch profile details on load
async function loadProfile() {
    try {
        const response = await fetch(window.basePath + '/api/user/profile', {
            credentials: 'include'
        });
        if (!response.ok) {
            if (response.status === 401) {
                window.location.href = window.basePath + '/login';
                return;
            }
            throw new Error('Erreur lors du chargement du profil.');
        }

        const data = await response.json();
        const user = data.user;

        // Set values in form
        document.getElementById('username').value = user.username;
        document.getElementById('email').value = user.email;
        document.getElementById('bio').value = user.bio || '';

        // Set summary
        document.getElementById('summaryUsername').textContent = user.username;
        document.getElementById('summaryRole').textContent = user.role;

        // Formater date
        const dateOptions = { year: 'numeric', month: 'long', day: 'numeric' };
        const createdDate = new Date(user.created_at).toLocaleDateString('fr-FR', dateOptions);
        document.getElementById('summaryCreated').textContent = `Membre depuis le ${createdDate}`;

        // Set avatar selection
        if (user.avatar) {
            currentSelectedAvatar = user.avatar;
            const DEFAULT_AVATAR = `${window.basePath}/frontend/assets/avatars/default_avatar.png`;
            const avatarEl = document.getElementById('profileAvatar');
            avatarEl.src = `${window.basePath}/frontend/assets/avatars/${user.avatar}`;
            avatarEl.onerror = () => { avatarEl.src = DEFAULT_AVATAR; };

            // Mark as selected in gallery
            document.querySelectorAll('.avatar-option').forEach(img => {
                if (img.getAttribute('data-avatar') === user.avatar) {
                    img.classList.add('selected');
                } else {
                    img.classList.remove('selected');
                }
            });
        }

        // Load stats (build count + avg synergy)
        const statsResponse = await fetch(window.basePath + '/api/user/dashboard-stats', {
            credentials: 'include'
        });
        if (statsResponse.ok) {
            const statsData = await statsResponse.json();
            document.getElementById('statBuilds').textContent = statsData.build_count ?? 0;
            const synergyEl = document.getElementById('statAvgSynergy');
            if (synergyEl) {
                synergyEl.textContent = statsData.avg_synergy !== null && statsData.avg_synergy !== undefined
                    ? statsData.avg_synergy + '/100'
                    : '—';
            }
        }

    } catch (error) {
        console.error(error);
        showAlert('error', 'Erreur de connexion avec le serveur.');
    }
}

// Handle avatar selection clicks
document.querySelectorAll('.avatar-option').forEach(img => {
    img.addEventListener('click', function () {
        document.querySelectorAll('.avatar-option').forEach(opt => opt.classList.remove('selected'));
        this.classList.add('selected');
        currentSelectedAvatar = this.getAttribute('data-avatar');
        document.getElementById('profileAvatar').src = `${window.basePath}/frontend/assets/${currentSelectedAvatar}`;
    });
});

// Submit main profile form - only if exists
const profileForm = document.getElementById('profileForm');
if (profileForm) {
    profileForm.addEventListener('submit', async function (e) {
        e.preventDefault();
        const username = document.getElementById('username').value;
        const email = document.getElementById('email').value;
        const bio = document.getElementById('bio').value;
        const saveBtn = document.getElementById('saveProfileBtn');

        saveBtn.disabled = true;
        saveBtn.textContent = 'Enregistrement...';

        try {
            const response = await fetch(window.basePath + '/api/user/profile', {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                credentials: 'include',
                body: JSON.stringify({
                    username,
                    email,
                    bio,
                    avatar: currentSelectedAvatar
                })
            });

            const result = await response.json();
            if (response.ok) {
                showAlert('success', 'Profil mis à jour avec succès.');
                document.getElementById('summaryUsername').textContent = username;
            } else {
                showAlert('error', result.error || 'Erreur lors de la mise à jour.');
            }
        } catch (error) {
            showAlert('error', 'Impossible de contacter le serveur.');
        } finally {
            saveBtn.disabled = false;
            saveBtn.textContent = 'Enregistrer les Modifications';
        }
    });
}

// Submit security (password change) form - only if exists
const securityForm = document.getElementById('securityForm');
if (securityForm) {
    securityForm.addEventListener('submit', async function (e) {
        e.preventDefault();
        const password = document.getElementById('newPassword').value;
        const confirm = document.getElementById('confirmPassword').value;
        const saveBtn = document.getElementById('saveSecurityBtn');

        if (!password) {
            showAlert('error', 'Veuillez saisir un nouveau mot de passe.');
            return;
        }

        if (password !== confirm) {
            showAlert('error', 'Les mots de passe ne correspondent pas.');
            return;
        }

        saveBtn.disabled = true;
        saveBtn.textContent = 'Mise à jour...';

        try {
            const response = await fetch(window.basePath + '/api/user/profile', {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                credentials: 'include',
                body: JSON.stringify({ password })
            });

            const result = await response.json();
            if (response.ok) {
                showAlert('success', 'Mot de passe modifié avec succès.');
                document.getElementById('newPassword').value = '';
                document.getElementById('confirmPassword').value = '';
            } else {
                showAlert('error', result.error || 'Erreur lors du changement de mot de passe.');
            }
        } catch (error) {
            showAlert('error', 'Impossible de contacter le serveur.');
        } finally {
            saveBtn.disabled = false;
            saveBtn.textContent = 'Mettre à jour le mot de passe';
        }
    });
}

// Load details on startup
loadProfile();
