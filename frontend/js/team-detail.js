document.addEventListener('DOMContentLoaded', async () => {
    const teamName         = document.getElementById('teamName');
    const teamDescription  = document.getElementById('teamDescription');
    const teamCreatedAt    = document.getElementById('teamCreatedAt');
    const teamLeader       = document.getElementById('teamLeader');
    const membersList      = document.getElementById('membersList');
    const memberCount      = document.getElementById('memberCount');
    const pendingInvitations = document.getElementById('pendingInvitations');
    const pendingInvitationsCard = document.getElementById('pendingInvitationsCard');
    const actionsCard      = document.getElementById('actionsCard');
    const editTeamBtn      = document.getElementById('editTeamBtn');
    const inviteBtn        = document.getElementById('inviteBtn');
    const deleteTeamBtn    = document.getElementById('deleteTeamBtn');
    const leaveBtn         = document.getElementById('leaveBtn');

    let currentTeamData = null;

    const editTeamModalElement = document.getElementById('editTeamModal');
    const editTeamModal = {
        show: () => {
            if (editTeamModalElement) {
                editTeamModalElement.classList.remove('hidden');
                setTimeout(() => editTeamModalElement.querySelector('.inline-block')?.classList.replace('scale-95', 'scale-100'), 10);
            }
        },
        hide: () => {
            if (editTeamModalElement) editTeamModalElement.classList.add('hidden');
        }
    };
    const saveEditTeamBtn = document.getElementById('saveEditTeamBtn');

    const inviteMemberModalElement = document.getElementById('inviteMemberModal');
    const inviteMemberModal = {
        show: () => {
            if (inviteMemberModalElement) {
                inviteMemberModalElement.classList.remove('hidden');
                setTimeout(() => inviteMemberModalElement.querySelector('.inline-block')?.classList.replace('scale-95', 'scale-100'), 10);
            }
        },
        hide: () => {
            if (inviteMemberModalElement) inviteMemberModalElement.classList.add('hidden');
        }
    };
    const sendInviteBtn = document.getElementById('sendInviteBtn');

    /* ── basePath ── */
    if (typeof window.basePath === 'undefined') {
        const pathParts = window.location.pathname.split('/');
        const beyondFogIndex = pathParts.indexOf('BeyondFog');
        window.basePath = beyondFogIndex !== -1
            ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
            : '';
    }
    const BASE = window.basePath;

    /* ── teamId ── */
    const urlParams = new URLSearchParams(window.location.search);
    let teamId = urlParams.get('id');
    if (!teamId) {
        const pathParts = window.location.pathname.split('/');
        const teamIndex = pathParts.indexOf('team');
        if (teamIndex !== -1 && pathParts[teamIndex + 1]) {
            teamId = pathParts[teamIndex + 1];
        }
    }
    if (!teamId) {
        showAlert('danger', 'Équipe non trouvée');
        return;
    }

    await loadTeamDetails();

    editTeamBtn.addEventListener('click', editTeam);
    inviteBtn.addEventListener('click', inviteMembers);
    if (deleteTeamBtn) deleteTeamBtn.addEventListener('click', deleteTeam);
    leaveBtn.addEventListener('click', leaveTeam);
    if (saveEditTeamBtn) saveEditTeamBtn.addEventListener('click', submitEditTeam);
    if (sendInviteBtn)   sendInviteBtn.addEventListener('click', submitInviteMember);

    /* ── Tabs ── */
    const tabs = document.querySelectorAll('.team-tab');
    const panels = {
        membres: document.getElementById('panelMembres'),
        builds:  document.getElementById('panelBuilds'),
        activite: document.getElementById('panelActivite'),
    };
    tabs.forEach(tab => {
        tab.addEventListener('click', () => {
            tabs.forEach(t => t.classList.remove('active'));
            Object.values(panels).forEach(p => {
                if (p) { p.style.display = 'none'; p.classList.remove('active'); }
            });
            tab.classList.add('active');
            const targetPanel = panels[tab.dataset.tab];
            if (targetPanel) {
                targetPanel.style.display = 'block';
                targetPanel.classList.add('active');
            }
            if (tab.dataset.tab === 'activite') {
                loadActivities();
            }
        });
    });

    /* ══════════════════════════════════════════
       LOAD TEAM DETAILS
    ══════════════════════════════════════════ */
    async function loadTeamDetails() {
        try {
            const response = await fetch(BASE + `/api/team/${teamId}`);
            const result   = await response.json();
            if (!response.ok) { showAlert('danger', 'Erreur lors du chargement de l\'équipe'); return; }

            const team = result.team;
            currentTeamData = team;

            teamName.textContent = team.name;
            if (team.description && team.description.trim() !== '') {
                teamDescription.textContent = team.description;
                teamDescription.style.display = 'block';
            } else {
                teamDescription.style.display = 'none';
            }
            teamCreatedAt.textContent = new Date(team.created_at).toLocaleDateString('fr-FR');
            teamLeader.textContent    = team.leader_name;

            editTeamBtn.style.display   = team.can_edit   ? 'block' : 'none';
            inviteBtn.style.display     = team.can_invite  ? 'block' : 'none';
            
            if (actionsCard) {
                actionsCard.style.display = team.is_member ? 'block' : 'none';
            }

            if (team.is_captain) {
                if (deleteTeamBtn) deleteTeamBtn.style.display = 'block';
                leaveBtn.style.display = 'none';
                if (pendingInvitationsCard) pendingInvitationsCard.style.display = 'block';
            } else if (team.is_member) {
                if (deleteTeamBtn) deleteTeamBtn.style.display = 'none';
                leaveBtn.style.display = 'block';
                if (pendingInvitationsCard) pendingInvitationsCard.style.display = 'none';
            } else {
                if (deleteTeamBtn) deleteTeamBtn.style.display = 'none';
                leaveBtn.style.display = 'none';
                if (pendingInvitationsCard) pendingInvitationsCard.style.display = 'none';
            }

            const buildsTab = document.getElementById('tabBuilds');
            const activiteTab = document.getElementById('tabActivite');
            if (team.is_member || team.is_admin) {
                buildsTab.style.display = 'inline-block';
                activiteTab.style.display = 'inline-block';
                loadTeamBuilds();
                loadActivities();
            } else {
                buildsTab.style.display = 'none';
                activiteTab.style.display = 'none';
            }

            /* Members */
            membersList.innerHTML = '';
            if (team.members && team.members.length > 0) {
                memberCount.textContent = team.members.length;
                team.members.forEach(member => {
                    const roleColor = member.role === 'captain' ? 'bg-indigo-500/20 text-indigo-400 border border-indigo-500/30' : (member.role === 'manager' ? 'bg-emerald-500/20 text-emerald-400 border border-emerald-500/30' : 'bg-slate-500/20 text-slate-300 border border-slate-500/30');
                    const el = document.createElement('div');
                    el.className = 'flex justify-between items-center bg-black/20 px-4 py-3 rounded-lg border border-[rgba(255,255,255,0.05)] min-h-[60px]';
                    el.innerHTML = `
                        <div class="flex items-center gap-3">
                            <span class="px-2 py-0.5 rounded text-[10px] font-bold uppercase tracking-wider ${roleColor}">${member.role}</span>
                            <h6 class="mb-0 text-white font-medium">${member.username}</h6>
                        </div>
                        ${member.can_remove ? `
                            <button class="text-gray-500 hover:text-[#ff4d4d] transition-colors w-8 h-8 flex items-center justify-center rounded-lg hover:bg-white/5" onclick="removeMember(${member.id})" title="Remove from team">
                                <i class="fas fa-trash-alt"></i>
                            </button>
                            ` : ''}
                    `;
                    membersList.appendChild(el);
                });
            }

            /* Pending invitations */
            pendingInvitations.innerHTML = '';
            if (team.pending_invitations && team.pending_invitations.length > 0) {
                team.pending_invitations.forEach(inv => {
                    const el = document.createElement('div');
                    el.className = 'flex justify-between items-center bg-black/20 p-3 rounded-lg border border-[rgba(255,255,255,0.05)]';
                    el.innerHTML = `
                        <span class="text-white">${inv.email}</span>
                        <span class="text-xs text-gray-500 bg-gray-800 px-2 py-1 rounded">Pending</span>
                    `;
                    pendingInvitations.appendChild(el);
                });
                document.getElementById('noInvitations').style.display = 'none';
            } else {
                document.getElementById('noInvitations').style.display = 'block';
            }
        } catch (error) {
            showAlert('danger', 'Error: ' + error.message);
        }
    }

    /* ══════════════════════════════════════════
       LOAD TEAM BUILDS  (rich cards)
    ══════════════════════════════════════════ */
    async function loadTeamBuilds() {
        const buildsContainer = document.getElementById('buildsListContainer');
        if (!buildsContainer) return;

        buildsContainer.innerHTML = '<div class="text-center py-4"><i class="fas fa-spinner fa-spin fa-2x" style="color:#94a3b8;"></i></div>';

        try {
            const response = await fetch(BASE + `/api/team/${teamId}/builds`);
            const result   = await response.json();

            if (!response.ok) {
                buildsContainer.innerHTML = `<div class="col-span-full flex flex-col items-center justify-center p-8 text-red-400 bg-red-500/10 rounded-xl border border-red-500/20"><i class="fas fa-exclamation-triangle text-3xl mb-3"></i><p>${result.error || 'Error loading builds'}</p></div>`;
                return;
            }

            const builds = result.builds;
            if (!builds || builds.length === 0) {
                buildsContainer.innerHTML = `
                    <div class="col-span-full flex flex-col items-center justify-center p-12 text-gray-400 bg-black/20 rounded-xl border border-white/5">
                        <i class="fas fa-hammer text-4xl mb-4 text-gray-600"></i>
                        <p class="text-lg">No builds shared with the team yet.</p>
                    </div>`;
                return;
            }

            buildsContainer.innerHTML = '';

            builds.forEach(build => {
                const typeClass = build.build_type === 'killer' ? 'killer' : 'survivor';
                const typeLabel = build.build_type === 'killer' ? 'Killer' : 'Survivor';
                const date      = new Date(build.created_at).toLocaleDateString('fr-FR');

                /* Character */
                const characterHtml = build.character_name
                    ? `<div class="tb-character">
                            ${build.character_icon
                                ? `<img src="${BASE}${build.character_icon}" alt="${build.character_name}" class="tb-char-icon">`
                                : `<div class="tb-char-placeholder"><i class="fas fa-user"></i></div>`}
                            <span class="tb-char-name">${build.character_name}</span>
                       </div>`
                    : '';

                /* Perks */
                const perksHtml = (build.perks && build.perks.length > 0)
                    ? `<div class="tb-section">
                            <span class="tb-section-label">Perks</span>
                            <div class="tb-icon-row">
                                ${build.perks.slice(0, 4).map(p => `
                                    <div class="tb-icon-slot" title="${p.name}">
                                    ${p.icon
                                        ? `<div class="tb-icon-slot tb-icon-image" title="${p.name}">
                                                <img src="${BASE}${p.icon}" alt="${p.name}">
                                        </div>`
                                        : `<div class="tb-icon-slot" title="${p.name}">
                                                <div class="tb-icon-fallback">${p.name.charAt(0)}</div>
                                        </div>`
                                    }
                                    </div>`).join('')}
                            </div>
                       </div>`
                    : '';

                /* Item */
                const itemHtml = build.item_name
                    ? `<div class="tb-icon-slot" title="${build.item_name}">
                            ${build.item_icon
                                ? `<img src="${BASE}${build.item_icon}" alt="${build.item_name}">`
                                : `<div class="tb-icon-fallback"><i class="fas fa-box"></i></div>`}
                       </div>`
                    : '';

                /* Addons */
                const addonsHtml = (build.addons && build.addons.length > 0)
                    ? build.addons.slice(0, 2).map(a => `
                        <div class="tb-icon-slot" title="${a.name}">
                            ${a.icon
                                ? `<img src="${BASE}${a.icon}" alt="${a.name}">`
                                : `<div class="tb-icon-fallback">${a.name.charAt(0)}</div>`}
                        </div>`).join('')
                    : '';

                /* Offering */
                const offeringHtml = build.offering_name
                    ? `<div class="tb-icon-slot tb-offering-slot" title="${build.offering_name}">
                            ${build.offering_icon
                                ? `<img src="${BASE}${build.offering_icon}" alt="${build.offering_name}">`
                                : `<div class="tb-icon-fallback"><i class="fas fa-fire"></i></div>`}
                       </div>`
                    : '';

                /* Equipment row — only if there's something to show */
                const hasEquipment = itemHtml || addonsHtml || offeringHtml;
                const equipmentHtml = hasEquipment
                    ? `<div class="tb-section">
                            <span class="tb-section-label">Équipement</span>
                            <div class="tb-icon-row">
                                ${itemHtml}${addonsHtml}${offeringHtml}
                            </div>
                       </div>`
                    : '';

                /* Full card */
                const card = document.createElement('div');
                card.innerHTML = `
                    <div class="h-full bg-[rgba(30,41,59,0.7)] backdrop-blur-md border border-[rgba(255,255,255,0.08)] rounded-xl p-5 flex flex-col gap-4 transition-all hover:border-[#ff4d4d]/30 hover:shadow-[0_10px_20px_rgba(255,77,77,0.1)] relative overflow-hidden group">
                        <div class="absolute top-0 left-0 w-1 h-full ${typeClass === 'killer' ? 'bg-red-500' : 'bg-emerald-500'} opacity-50 group-hover:opacity-100 transition-opacity"></div>
                        <div class="flex justify-between items-start gap-4">
                            <div>
                                <h6 class="text-lg font-bold text-white m-0 truncate mb-1">${build.title}</h6>
                                <span class="text-[10px] font-bold uppercase px-2 py-0.5 rounded ${typeClass === 'killer' ? 'bg-red-500/20 text-red-400 border border-red-500/30' : 'bg-emerald-500/20 text-emerald-400 border border-emerald-500/30'}">${typeLabel}</span>
                            </div>
                            <div class="shrink-0">
                                ${build.character_icon
                                    ? `<img src="${BASE}${build.character_icon}" alt="${build.character_name}" class="w-10 h-10 rounded border border-gray-600 object-cover">`
                                    : `<div class="w-10 h-10 rounded border border-gray-600 bg-gray-800 flex items-center justify-center text-gray-500"><i class="fas fa-user"></i></div>`}
                            </div>
                        </div>

                        ${build.description ? `<p class="text-gray-400 text-sm line-clamp-2 m-0">${build.description}</p>` : ''}

                        <div class="flex-grow">
                            <!-- We can just re-use the generic flex layout for perks/equipments, but simplified for Tailwind -->
                            <div class="flex gap-2 mb-3 mt-1">
                                ${build.perks && build.perks.length > 0 ? build.perks.slice(0, 4).map(p => `
                                    <div class="w-8 h-8 rounded bg-black/40 border border-gray-600 flex items-center justify-center overflow-hidden" title="${p.name}">
                                        ${p.icon ? `<img src="${BASE}${p.icon}" class="w-full h-full object-cover">` : `<span class="text-xs text-gray-500">${p.name.charAt(0)}</span>`}
                                    </div>`).join('') : ''}
                            </div>
                            
                            ${hasEquipment ? `<div class="flex gap-2 opacity-80">
                                ${build.item_icon ? `<div class="w-8 h-8 rounded bg-black/40 border border-gray-700 flex items-center justify-center overflow-hidden"><img src="${BASE}${build.item_icon}" title="${build.item_name}" class="w-full h-full object-cover"></div>` : ''}
                                ${build.addons && build.addons.length > 0 ? build.addons.slice(0, 2).map(a => `
                                    <div class="w-8 h-8 rounded bg-black/40 border border-gray-700 flex items-center justify-center overflow-hidden"><img src="${BASE}${a.icon}" title="${a.name}" class="w-full h-full object-cover"></div>`).join('') : ''}
                                ${build.offering_icon ? `<div class="w-8 h-8 rounded bg-black/40 border border-gray-700 flex items-center justify-center overflow-hidden"><img src="${BASE}${build.offering_icon}" title="${build.offering_name}" class="w-full h-full object-cover"></div>` : ''}
                            </div>` : ''}
                        </div>

                        <div class="border-t border-gray-700 pt-3 flex justify-between items-center text-xs text-gray-400 mt-auto">
                            <div class="flex flex-col gap-1">
                                <span><i class="fas fa-user mr-1 text-gray-500"></i>${build.creator_name || 'Unknown'}</span>
                                <span><i class="fas fa-calendar mr-1 text-gray-500"></i>${date}</span>
                            </div>
                            <a href="${BASE}/build/${build.id}" class="px-3 py-1.5 bg-gray-800 hover:bg-gray-700 text-white rounded transition-colors">View <i class="fas fa-arrow-right ml-1"></i></a>
                        </div>
                    </div>`;

                buildsContainer.appendChild(card);
            });

        } catch (error) {
            buildsContainer.innerHTML = `<div class="col-span-full flex flex-col items-center justify-center p-8 text-red-400 bg-red-500/10 rounded-xl border border-red-500/20"><i class="fas fa-exclamation-triangle text-3xl mb-3"></i><p>Error: ${error.message}</p></div>`;
        }
    }

    /* ══════════════════════════════════════════
       LOAD TEAM ACTIVITIES
    ══════════════════════════════════════════ */
    async function loadActivities() {
        const container = document.getElementById('activiteListContainer');
        if (!container) return;
        container.innerHTML = '<div class="text-center py-4"><i class="fas fa-spinner fa-spin fa-2x" style="color:#94a3b8;"></i></div>';

        try {
            const response = await fetch(BASE + `/api/team/${teamId}/activities`);
            const result   = await response.json();

            if (!response.ok) {
                container.innerHTML = `<div class="flex flex-col items-center justify-center p-8 text-red-400 bg-red-500/10 rounded-xl border border-red-500/20"><i class="fas fa-exclamation-triangle text-3xl mb-3"></i><p>${result.error || 'Error loading activities'}</p></div>`;
                return;
            }

            const activities = result.activities;
            if (!activities || activities.length === 0) {
                container.innerHTML = `
                    <div class="flex flex-col items-center justify-center p-12 text-gray-400 bg-black/20 rounded-xl border border-white/5">
                        <i class="fas fa-history text-4xl mb-4 text-gray-600"></i>
                        <p class="text-lg">No recent activity.</p>
                    </div>`;
                return;
            }

            const iconMap = {
                team_create:  { icon: 'fa-flag', color: '#6366f1' },
                team_update:  { icon: 'fa-edit', color: '#94a3b8' },
                member_invite: { icon: 'fa-envelope', color: '#f59e0b' },
                member_join:  { icon: 'fa-user-plus', color: '#10b981' },
                member_leave: { icon: 'fa-sign-out-alt', color: '#ef4444' },
                build_create: { icon: 'fa-hammer', color: '#6366f1' },
                build_update: { icon: 'fa-wrench', color: '#94a3b8' },
            };

            container.innerHTML = '<ul class="flex flex-col gap-4">' + activities.map(a => {
                const meta = iconMap[a.activity_type] || { icon: 'fa-circle', color: '#94a3b8' };
                const date = new Date(a.created_at).toLocaleString('fr-FR', { day: '2-digit', month: 'short', hour: '2-digit', minute: '2-digit' });
                return `
                    <li class="flex items-start gap-4 p-3 rounded-lg hover:bg-white/5 transition-colors border border-transparent hover:border-white/5">
                        <div class="w-10 h-10 rounded-full flex items-center justify-center shrink-0 mt-1" style="background: ${meta.color}22; color: ${meta.color}; border: 1px solid ${meta.color}44;">
                            <i class="fas ${meta.icon}"></i>
                        </div>
                        <div class="flex-grow">
                            <p class="text-white text-sm m-0 leading-relaxed">${a.description}</p>
                            <span class="text-xs text-gray-500 mt-1 block"><i class="far fa-clock mr-1"></i>${date}</span>
                        </div>
                    </li>`;
            }).join('') + '</ul>';

        } catch (error) {
            container.innerHTML = `<div class="flex flex-col items-center justify-center p-8 text-red-400 bg-red-500/10 rounded-xl border border-red-500/20"><i class="fas fa-exclamation-triangle text-3xl mb-3"></i><p>Error: ${error.message}</p></div>`;
        }
    }

    /* ══════════════════════════════════════════
       ACTIONS
    ══════════════════════════════════════════ */
    function editTeam() {
        if (editTeamModal && currentTeamData) {
            document.getElementById('editTeamName').value        = currentTeamData.name;
            document.getElementById('editTeamDescription').value = currentTeamData.description || '';
            editTeamModal.show();
        }
    }

    async function submitEditTeam() {
        const name        = document.getElementById('editTeamName').value.trim();
        const description = document.getElementById('editTeamDescription').value.trim();
        if (!name) { showAlert('danger', 'Team name is required.'); return; }
        try {
            const response = await fetch(BASE + `/api/team/${teamId}`, {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ name, description })
            });
            const result = await response.json();
            if (!response.ok) { showAlert('danger', result.error || 'Error while updating team'); return; }
            editTeamModal.hide();
            showAlert('success', 'Team updated successfully.');
            await loadTeamDetails();
        } catch (error) {
            showAlert('danger', 'Network error: ' + error.message);
        }
    }

    function inviteMembers() {
        if (inviteMemberModal) {
            document.getElementById('inviteMemberForm').reset();
            inviteMemberModal.show();
        }
    }

    async function submitInviteMember() {
        const email = document.getElementById('inviteEmail').value.trim();
        if (!email) { showAlert('danger', 'Email address is required.'); return; }
        try {
            const response = await fetch(BASE + '/api/team/invite', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ team_id: parseInt(teamId), email })
            });
            const result = await response.json();
            if (!response.ok) { showAlert('danger', result.error || 'Error while inviting member'); return; }
            inviteMemberModal.hide();
            showAlert('success', 'Invitation sent!');
            await loadTeamDetails();
        } catch (error) {
            showAlert('danger', 'Network error: ' + error.message);
        }
    }

    async function leaveTeam() {
        if (!confirm('Are you sure you want to leave this team?')) return;
        try {
            const response = await fetch(BASE + `/api/team/${teamId}/leave`, { method: 'POST' });
            const result   = await response.json();
            if (!response.ok) { showAlert('danger', result.error || 'Error'); return; }
            showAlert('success', 'You left the team');
            setTimeout(() => { window.location.href = BASE + '/teams'; }, 1000);
        } catch (error) {
            showAlert('danger', 'Error: ' + error.message);
        }
    }

    async function deleteTeam() {
        if (!confirm('Are you sure you want to permanently delete this team? This action cannot be undone.')) return;
        try {
            const response = await fetch(BASE + `/api/team/${teamId}`, { method: 'DELETE' });
            const result   = await response.json();
            if (!response.ok) { showAlert('danger', result.error || 'Error while deleting team'); return; }
            showAlert('success', 'Team deleted successfully.');
            setTimeout(() => { window.location.href = BASE + '/teams'; }, 1000);
        } catch (error) {
            showAlert('danger', 'Error: ' + error.message);
        }
    }

    async function removeMember(memberId) {
        if (!confirm('Are you sure you want to remove this member?')) return;
        try {
            const response = await fetch(BASE + `/api/team/${teamId}/member/${memberId}`, { method: 'DELETE' });
            const result   = await response.json();
            if (!response.ok) { showAlert('danger', result.error || 'Error while removing member'); return; }
            showAlert('success', 'Member removed successfully.');
            await loadTeamDetails();
        } catch (error) {
            showAlert('danger', 'Network error: ' + error.message);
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

        requestAnimationFrame(() => alert.classList.remove('translate-x-full'));
        setTimeout(() => {
            alert.classList.add('translate-x-full', 'opacity-0');
            setTimeout(() => alert.remove(), 300);
        }, 5000);
    }

    window.removeMember = removeMember;
});