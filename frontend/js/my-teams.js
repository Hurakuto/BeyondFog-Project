document.addEventListener('DOMContentLoaded', async () => {
    const teamsContainer = document.getElementById('teamsContainer');
    const searchInput = document.getElementById('searchInput');
    const searchBtn = document.getElementById('searchBtn');
    const loadingSpinner = document.getElementById('loadingSpinner');
    const noTeamsMessage = document.getElementById('noTeamsMessage');
    const createTeamBtn = document.getElementById('createTeamBtn');
    
    // Modal elements
    const createTeamModalElement = document.getElementById('createTeamModal');
    const createTeamModal = {
        show: () => {
            if (createTeamModalElement) {
                createTeamModalElement.classList.remove('hidden');
                setTimeout(() => createTeamModalElement.querySelector('.inline-block')?.classList.replace('scale-95', 'scale-100'), 10);
            }
        },
        hide: () => {
            if (createTeamModalElement) createTeamModalElement.classList.add('hidden');
        }
    };
    const saveTeamBtn = document.getElementById('saveTeamBtn');

    // Calcul du basePath globale
    if (typeof window.basePath === 'undefined') {
        const pathParts = window.location.pathname.split('/');
        const beyondFogIndex = pathParts.indexOf('BeyondFog');
        window.basePath = beyondFogIndex !== -1
            ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
            : '';
    }
    const BASE = window.basePath;

    let allMyTeams = [];

    // Event listeners
    searchBtn.addEventListener('click', () => renderTeams(searchInput.value));
    searchInput.addEventListener('input', () => renderTeams(searchInput.value));
    
    createTeamBtn.addEventListener('click', createTeam);
    if (saveTeamBtn) saveTeamBtn.addEventListener('click', submitCreateTeam);

    // Charger les équipes au démarrage
    await loadTeams();

    async function loadTeams() {
        teamsContainer.innerHTML = '';
        loadingSpinner.classList.remove('hidden');
        noTeamsMessage.classList.add('hidden');

        try {
            const url = BASE + '/api/user/teams';

            const response = await fetch(url, { credentials: 'include' });
            const result = await response.json();

            loadingSpinner.classList.add('hidden');

            if (!response.ok) {
                showAlert('danger', 'Erreur lors du chargement des équipes');
                return;
            }

            allMyTeams = result.teams || [];
            
            renderTeams(searchInput.value);

        } catch (error) {
            loadingSpinner.classList.add('hidden');
            showAlert('danger', 'Erreur : ' + error.message);
        }
    }

    function renderTeams(searchQuery = '') {
        teamsContainer.innerHTML = '';
        
        const filteredTeams = allMyTeams.filter(team => {
            const term = searchQuery.toLowerCase();
            return (team.name && team.name.toLowerCase().includes(term)) || 
                   (team.description && team.description.toLowerCase().includes(term));
        });

        if (filteredTeams.length === 0) {
            noTeamsMessage.classList.remove('hidden');
            if (searchQuery && allMyTeams.length > 0) {
                noTeamsMessage.querySelector('p').textContent = "No team matches your search.";
            } else {
                noTeamsMessage.querySelector('p').textContent = "You don't belong to any teams yet.";
            }
            return;
        } else {
            noTeamsMessage.classList.add('hidden');
        }

        filteredTeams.forEach(team => {
            const teamCard = document.createElement('div');
            teamCard.innerHTML = `
                <div class="h-full bg-[rgba(30,41,59,0.7)] backdrop-blur-md border border-[rgba(255,255,255,0.08)] rounded-xl p-6 shadow-xl transition-all duration-300 hover:-translate-y-1 hover:border-[#ff4d4d]/30 hover:shadow-[0_15px_30px_rgba(255,77,77,0.1)] flex flex-col">
                    <h5 class="text-xl font-bold text-white mb-3">${team.name}</h5>
                    <p class="text-gray-400 text-sm leading-relaxed mb-5 flex-grow">${team.description || 'Pas de description'}</p>
                    <p class="flex items-center gap-2 text-xs text-gray-400 border-t border-[rgba(255,255,255,0.05)] pt-3 mb-4">
                        <i class="fas fa-users text-[#ff4d4d]"></i> ${team.member_count} membre(s)
                    </p>
                    <div class="mt-auto border-t border-[rgba(255,255,255,0.05)] pt-4 flex gap-2">
                        <a href="${BASE}/team/${team.id}" class="block flex-1 text-center px-4 py-2 bg-indigo-500/20 text-indigo-400 border border-indigo-500/50 rounded-lg hover:bg-indigo-500/30 hover:text-white transition-colors font-medium">
                            Voir l'équipe
                        </a>
                    </div>
                </div>
            `;
            teamsContainer.appendChild(teamCard);
        });
    }

    function createTeam() {
        if (createTeamModal) {
            document.getElementById('createTeamForm').reset();
            const errorDiv = document.getElementById('createTeamError');
            if (errorDiv) errorDiv.classList.add('hidden');
            createTeamModal.show();
        } else {
            showAlert('warning', 'Erreur de chargement de la modale.');
        }
    }

    async function submitCreateTeam() {
        const name = document.getElementById('teamName').value.trim();
        const description = document.getElementById('teamDescription').value.trim();
        const errorDiv = document.getElementById('createTeamError');

        function showModalError(msg) {
            if (errorDiv) {
                errorDiv.textContent = msg;
                errorDiv.classList.remove('hidden');
            } else {
                showAlert('danger', msg);
            }
        }

        if (!name) {
            showModalError("Le nom de l'équipe est obligatoire.");
            return;
        }

        try {
            const response = await fetch(BASE + '/api/team/create', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                credentials: 'include',
                body: JSON.stringify({ name, description })
            });

            const result = await response.json();

            if (!response.ok) {
                showModalError(result.error || "Erreur lors de la création de l'équipe");
                return;
            }

            createTeamModal.hide();
            showAlert('success', 'Équipe créée avec succès !');
            await loadTeams();
        } catch (error) {
            showModalError('Erreur réseau : ' + error.message);
        }
    }

    function showAlert(type, message) {
        const toastContainer = document.getElementById('toastContainer');
        if (!toastContainer) return;

        const bgColors = {
            'success': 'bg-emerald-500/20 border-emerald-500/50 text-emerald-200',
            'danger': 'bg-red-500/20 border-red-500/50 text-red-200',
            'warning': 'bg-amber-500/20 border-amber-500/50 text-amber-200',
            'info': 'bg-blue-500/20 border-blue-500/50 text-blue-200'
        };

        const icons = {
            'success': 'fa-check-circle',
            'danger': 'fa-exclamation-circle',
            'warning': 'fa-exclamation-triangle',
            'info': 'fa-info-circle'
        };

        const alert = document.createElement('div');
        alert.className = `flex items-center gap-3 p-4 border rounded-xl shadow-lg backdrop-blur-md transform transition-all duration-300 translate-x-full ${bgColors[type] || bgColors['info']}`;
        alert.innerHTML = `
            <i class="fas ${icons[type] || icons['info']} text-lg"></i>
            <span class="flex-grow font-medium">${message}</span>
            <button onclick="this.parentElement.remove()" class="text-current opacity-70 hover:opacity-100 transition-opacity">
                <i class="fas fa-times"></i>
            </button>
        `;
        
        toastContainer.appendChild(alert);

        // Animate in
        requestAnimationFrame(() => {
            alert.classList.remove('translate-x-full');
        });

        setTimeout(() => {
            alert.classList.add('translate-x-full');
            alert.classList.add('opacity-0');
            setTimeout(() => alert.remove(), 300);
        }, 5000);
    }
});
