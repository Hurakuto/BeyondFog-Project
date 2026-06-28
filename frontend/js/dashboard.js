document.addEventListener('DOMContentLoaded', async () => {
    const buildCount = document.getElementById('buildCount');
    const favoriteCount = document.getElementById('favoriteCount');
    const teamCount = document.getElementById('teamCount');
    const invitationCount = document.getElementById('invitationCount');
    const recentBuilds = document.getElementById('recentBuilds');
    const recentFavorites = document.getElementById('recentFavorites');
    const myTeams = document.getElementById('myTeams');
    const pendingInvites = document.getElementById('pendingInvites');
    const noBuilds = document.getElementById('noBuilds');
    const noFavorites = document.getElementById('noFavorites');
    const noTeams = document.getElementById('noTeams');
    const noInvites = document.getElementById('noInvites');

    // Charger les données du dashboard
    await loadDashboard();

    async function loadDashboard() {
        try {
            // Charger les stats
            const statsResponse = await fetch(`${window.basePath}/api/user/dashboard-stats`);
            const statsResult = await statsResponse.json();

            if (statsResponse.ok) {
                buildCount.textContent = statsResult.build_count || 0;
                favoriteCount.textContent = statsResult.favorite_count || 0;
                teamCount.textContent = statsResult.team_count || 0;
                invitationCount.textContent = statsResult.invitation_count || 0;
            }

            // Charger les builds récentes
            const buildsResponse = await fetch(`${window.basePath}/api/user/builds?limit=5`);
            const buildsResult = await buildsResponse.json();

            if (buildsResponse.ok && buildsResult.builds && buildsResult.builds.length > 0) {
                noBuilds.style.display = 'none';
                buildsResult.builds.forEach(build => {
                    const buildItem = document.createElement('a');
                    buildItem.href = `${window.basePath}/build/${build.id}`;
                    buildItem.className = 'list-group-item list-group-item-action border-gray-700 bg-transparent hover:bg-white/5 transition-colors text-white';
                    buildItem.innerHTML = `
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-0 text-white">${build.title || build.name}</h6>
                            <small class="text-gray-400">${new Date(build.created_at).toLocaleDateString('fr-FR')}</small>
                        </div>
                    `;
                    recentBuilds.appendChild(buildItem);
                });
            } else {
                noBuilds.style.display = 'block';
            }

            // Charger les favoris récents
            const favResponse = await fetch(`${window.basePath}/api/user/favorites?limit=5`);
            const favResult = await favResponse.json();

            if (favResponse.ok && favResult.favorites && favResult.favorites.length > 0) {
                noFavorites.style.display = 'none';
                favResult.favorites.forEach(build => {
                    const favItem = document.createElement('a');
                    favItem.href = `${window.basePath}/build/${build.id}`;
                    favItem.className = 'list-group-item list-group-item-action border-gray-700 bg-transparent hover:bg-white/5 transition-colors text-white';
                    favItem.innerHTML = `
                        <div class="d-flex justify-content-between">
                            <h6 class="mb-0 text-white">${build.title}</h6>
                            <small class="text-gray-400">${new Date(build.created_at).toLocaleDateString('fr-FR')}</small>
                        </div>
                    `;
                    recentFavorites.appendChild(favItem);
                });
            } else {
                noFavorites.style.display = 'block';
            }

            // Charger les équipes
            const teamsResponse = await fetch(`${window.basePath}/api/user/teams?limit=5`);
            const teamsResult = await teamsResponse.json();

            if (teamsResponse.ok && teamsResult.teams && teamsResult.teams.length > 0) {
                noTeams.style.display = 'none';
                teamsResult.teams.forEach(team => {
                    const teamItem = document.createElement('a');
                    teamItem.href = `${window.basePath}/teams/${team.id}`;
                    teamItem.className = 'list-group-item list-group-item-action border-gray-700 bg-transparent hover:bg-white/5 transition-colors text-white';
                    teamItem.innerHTML = `
                        <h6 class="mb-0 text-white">${team.name}</h6>
                        <small class="text-gray-400"><i class="fas fa-users"></i> ${team.member_count} membre(s)</small>
                    `;
                    myTeams.appendChild(teamItem);
                });
            } else {
                noTeams.style.display = 'block';
            }

            // Charger les invitations en attente
            const invitationsResponse = await fetch(`${window.basePath}/api/user/invitations`);
            const invitationsResult = await invitationsResponse.json();

            if (invitationsResponse.ok && invitationsResult.invitations && invitationsResult.invitations.length > 0) {
                noInvites.style.display = 'none';
                invitationsResult.invitations.forEach(invitation => {
                    const inviteItem = document.createElement('div');
                    inviteItem.className = 'list-group-item';
                    inviteItem.innerHTML = `
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="mb-0">${invitation.team_name}</h6>
                                <small class="text-muted">Invited by ${invitation.invited_by}</small>
                            </div>
                            <div>
                                <button class="btn btn-sm btn-success" onclick="acceptInvitation(${invitation.id})">
                                    <i class="fas fa-check"></i>
                                </button>
                                <button class="btn btn-sm btn-danger" onclick="rejectInvitation(${invitation.id})">
                                    <i class="fas fa-times"></i>
                                </button>
                            </div>
                        </div>
                    `;
                    pendingInvites.appendChild(inviteItem);
                });
            } else {
                noInvites.style.display = 'block';
            }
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

    // Expose au global
    window.acceptInvitation = async (invitationId) => {
        try {
            const response = await fetch(`${window.basePath}/api/invitation/accept`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({ invitation_id: invitationId })
            });

            const result = await response.json();

            if (!response.ok) {
                showAlert('danger', result.error || 'Erreur');
                return;
            }

            showAlert('success', 'Invitation acceptée');
            location.reload();
        } catch (error) {
            showAlert('danger', 'Erreur : ' + error.message);
        }
    };

    window.rejectInvitation = async (invitationId) => {
        try {
            const response = await fetch(`${window.basePath}/api/invitation/decline`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({ invitation_id: invitationId })
            });

            const result = await response.json();

            if (!response.ok) {
                showAlert('danger', result.error || 'Erreur');
                return;
            }

            showAlert('success', 'Invitation rejetée');
            location.reload();
        } catch (error) {
            showAlert('danger', 'Erreur : ' + error.message);
        }
    };
});
