// La variable window.basePath est désormais injectée directement depuis navbar.phtml ou admin_navbar.phtml
// Cela garantit que toutes les requêtes sont correctement routées peu importe le dossier racine

// ===== Hamburger Menu =====
const navHamburger = document.getElementById('navHamburger');
const navMenu = document.getElementById('navMenu');

if (navHamburger && navMenu) {
    navHamburger.addEventListener('click', () => {
        navMenu.classList.toggle('hidden');
        const icons = navHamburger.querySelectorAll('svg');
        icons.forEach(i => i.classList.toggle('hidden'));
        icons.forEach(i => i.classList.toggle('block'));
    });
}

// Vérifier l'authentification et afficher les éléments protégés
async function checkAuthStatus() {
    try {
        const response = await fetch(window.basePath + '/api/user/profile', { method: 'GET' });
        const authRequiredElements = document.querySelectorAll('.nav-auth-required');
        
        if (response.ok) {
            // Utilisateur authentifié
            authRequiredElements.forEach(el => {
                el.style.display = 'block';
            });
        } else {
            // Utilisateur non authentifié
            authRequiredElements.forEach(el => {
                el.style.display = 'none';
            });
        }
    } catch (error) {
        console.error('Erreur lors de la vérification d\'authentification', error);
    }
}

// Vérifier au chargement
checkAuthStatus();

// Logique de déconnexion
function setupLogoutBtn(btnId) {
    const btn = document.getElementById(btnId);
    if (btn) {
        btn.addEventListener('click', async (e) => {
            // Seulement intercepter si on veut se déconnecter
            if (btn.textContent.trim().toLowerCase() === 'logout') {
                e.preventDefault();
                try {
                    const apiUrl = window.basePath + '/api/auth/logout';
                    await fetch(apiUrl, { method: 'POST' });
                    window.location.href = window.basePath + '/login';
                } catch (error) {
                    console.error('Erreur lors de la déconnexion', error);
                }
            }
            // Sinon laisser le lien normal (vers /login)
        });
    }
}

setupLogoutBtn('logBtn');
setupLogoutBtn('logBtnMobile');
