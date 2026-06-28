document.addEventListener('DOMContentLoaded', async () => {
    // Calcul du basePath
    if (typeof window.basePath === 'undefined') {
        const pathParts = window.location.pathname.split('/');
        const beyondFogIndex = pathParts.indexOf('BeyondFog');
        window.basePath = beyondFogIndex !== -1
            ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
            : '';
    }
    const BASE = window.basePath;

    const tableBody = document.getElementById('teamsTableBody');

    async function fetchTeams() {
        try {
            const res = await fetch(BASE + '/api/admin/teams', { credentials: 'include' });
            const data = await res.json();
            
            if (res.ok) {
                renderTeams(data.teams);
            } else {
                tableBody.innerHTML = `<tr><td colspan="6" style="color: red; text-align: center;">Error: ${data.error}</td></tr>`;
            }
        } catch (e) {
            tableBody.innerHTML = `<tr><td colspan="6" style="color: red; text-align: center;">Network error</td></tr>`;
        }
    }

    function renderTeams(teams) {
        if (!teams || teams.length === 0) {
            tableBody.innerHTML = `<tr><td colspan="6" style="text-align: center;">No teams found</td></tr>`;
            return;
        }

        tableBody.innerHTML = teams.map(team => `
            <tr>
                <td>${team.id}</td>
                <td><strong>${team.name}</strong></td>
                <td>${team.description || '-'}</td>
                <td>${team.owner_name || team.owner_id}</td>
                <td>${new Date(team.created_at).toLocaleDateString('en-GB')}</td>
                <td>
                    <button class="btn btn-danger delete-btn" data-id="${team.id}">Delete</button>
                </td>
            </tr>
        `).join('');

        document.querySelectorAll('.delete-btn').forEach(btn => {
            btn.addEventListener('click', (e) => deleteTeam(e.target.dataset.id));
        });
    }

    async function deleteTeam(teamId) {
        if (!confirm('Are you sure you want to delete this team? All its data will be lost.')) {
            return;
        }

        try {
            const res = await fetch(BASE + `/api/admin/team/${teamId}`, {
                method: 'DELETE',
                credentials: 'include'
            });
            const data = await res.json();
            
            if (res.ok) {
                fetchTeams(); // Refresh list
            } else {
                alert('Error: ' + (data.error || 'Unable to delete.'));
            }
        } catch (e) {
            alert('Network error.');
        }
    }

    // Init
    fetchTeams();
});
