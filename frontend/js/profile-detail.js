document.addEventListener('DOMContentLoaded', async () => {
    // Calcul du basePath globale
    if (typeof window.basePath === 'undefined') {
        const pathParts = window.location.pathname.split('/');
        const beyondFogIndex = pathParts.indexOf('BeyondFog');
        window.basePath = beyondFogIndex !== -1
            ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
            : '';
    }
    const BASE = window.basePath;

    // Récupérer l'ID de l'utilisateur depuis l'URL
    const urlParams = new URLSearchParams(window.location.search);
    let userId = urlParams.get('id');

    // Alternative si l'ID est passé dans le chemin de l'URL (/profile/id)
    if (!userId) {
        const pathParts = window.location.pathname.split('/');
        const profileIndex = pathParts.indexOf('profile');
        if (profileIndex !== -1 && pathParts[profileIndex + 1]) {
            userId = pathParts[profileIndex + 1];
        }
    }

    if (!userId) {
        console.error('ID utilisateur non spécifié');
        return;
    }

    // Charger les informations publiques
    try {
        const response = await fetch(BASE + `/api/user/profile/${userId}`);
        if (!response.ok) {
            console.error('Impossible de charger le profil de cet utilisateur');
            return;
        }

        const data = await response.json();
        const user = data.user;
        const builds = data.builds || [];
        const isAdminViewer = data.isAdminViewer || false;

        // Remplir les informations de l'utilisateur
        document.getElementById('profileUsername').textContent = user.username;
        document.getElementById('profileBio').textContent = user.bio || "Cet utilisateur n'a pas encore rédigé de biographie.";
        
        // Rôle
        const roleEl = document.getElementById('profileRole');
        roleEl.textContent = user.role;
        roleEl.className = `profile-badge ${user.role === 'admin' ? 'profile-badge-admin' : 'profile-badge-user'}`;

        // Avatar
        const avatarEl = document.getElementById('profileAvatar');
        const DEFAULT_AVATAR = `${BASE}/frontend/assets/avatars/default_avatar.png`;
        if (user.avatar) {
            avatarEl.src = `${BASE}/frontend/assets/avatars/${user.avatar}`;
        } else {
            avatarEl.src = DEFAULT_AVATAR;
        }
        avatarEl.onerror = () => { avatarEl.src = DEFAULT_AVATAR; };

        // Date de création
        const dateOptions = { year: 'numeric', month: 'long', day: 'numeric' };
        const createdDate = new Date(user.created_at).toLocaleDateString('fr-FR', dateOptions);
        document.getElementById('profileJoined').textContent = `Membre depuis le ${createdDate}`;

        // Configuration pour l'admin
        if (isAdminViewer) {
            const sectionTitle = document.getElementById('buildsSectionTitle');
            if (sectionTitle) sectionTitle.textContent = "Tous les Builds";

            const emptyText = document.getElementById('emptyBuildsText');
            if (emptyText) emptyText.textContent = "Aucun build disponible pour le moment.";

            document.getElementById('profileBuildsCount').textContent = `${builds.length} Build${builds.length > 1 ? 's' : ''}`;
        } else {
            document.getElementById('profileBuildsCount').textContent = `${builds.length} Build${builds.length > 1 ? 's' : ''} public${builds.length > 1 ? 's' : ''}`;
        }

        // Injecter les builds
        const buildsGrid = document.getElementById('publicBuildsGrid');
        const emptyState = document.getElementById('emptyBuildsState');
        buildsGrid.innerHTML = '';

        if (builds.length === 0) {
            emptyState.style.display = 'block';
        } else {
            emptyState.style.display = 'none';
            builds.forEach(build => {
                const buildCard = document.createElement('article');
                const typeClass = build.build_type === 'killer' ? 'killer' : 'survivor';
                const typeLabel = build.build_type === 'killer' ? 'Killer' : 'Survivor';
                const dateLabel = build.created_at ? new Date(build.created_at).toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' }) : '';
                
                buildCard.className = 'bg-slate-900/75 border border-indigo-500/10 rounded-2xl flex flex-col transition-all duration-250 relative overflow-hidden group hover:-translate-y-1.5 hover:shadow-[0_20px_40px_rgba(0,0,0,0.45)] hover:border-indigo-500/30';
                
                let visibilityBadgeHtml = '';
                if (isAdminViewer && build.visibility) {
                    let visLabel = build.visibility === 'public' ? 'Public' : (build.visibility === 'team' ? 'Team' : 'Private');
                    let visClass = build.visibility === 'public' ? 'bg-indigo-500/15 text-indigo-400 border-indigo-500/30' : (build.visibility === 'team' ? 'bg-amber-500/15 text-amber-500 border-amber-500/30' : 'bg-slate-500/15 text-slate-400 border-slate-500/30');
                    visibilityBadgeHtml = `<span class="px-2.5 py-1 rounded-full text-[0.7rem] font-bold tracking-wider whitespace-nowrap shrink-0 border ${visClass}">${visLabel}</span>`;
                }

                const hasEquipment = build.item || (build.addons && build.addons.length > 0);
                const hasCharacter = build.character && build.character.icon;
                const bigDiamond = !hasEquipment && !hasCharacter;
                const dSize = bigDiamond ? 120 : 90;
                const tSize = bigDiamond ? 46 : 36;
                const tOff = Math.floor(tSize / 2);

                const positions = [
                    `top: 0; left: 50%; margin-left: -${tOff}px;`,
                    `top: 50%; left: 0; margin-top: -${tOff}px;`,
                    `top: 50%; right: 0; margin-top: -${tOff}px;`,
                    `bottom: 0; left: 50%; margin-left: -${tOff}px;`
                ];

                let perksHtml = '';
                const perks = build.perks || [];
                for (let i = 0; i < 4; i++) {
                    if (i < perks.length) {
                        const perk = perks[i];
                        perksHtml += `
                            <div class="absolute bg-slate-800/90 border border-indigo-500/25 rounded-md rotate-45 overflow-hidden flex items-center justify-center transition-all duration-200 hover:scale-115 hover:shadow-[0_4px_12px_rgba(99,102,241,0.4)] hover:z-10 z-0" style="width: ${tSize}px; height: ${tSize}px; ${positions[i]}" title="${escapeHtml(perk.name || '')}">
                                ${perk.icon ? `<img src="${BASE}${escapeHtml(perk.icon)}" alt="${escapeHtml(perk.name || '')}" class="-rotate-45 scale-[1.35] w-[130%] h-[130%] object-contain">` : `<div class="-rotate-45 text-[0.55rem] font-bold text-slate-400 text-center">${escapeHtml((perk.name || '?').substring(0, 2))}</div>`}
                            </div>
                        `;
                    } else {
                        perksHtml += `
                            <div class="absolute bg-slate-800/90 border border-indigo-500/25 rounded-md rotate-45 overflow-hidden flex items-center justify-center border-dashed opacity-25" style="width: ${tSize}px; height: ${tSize}px; ${positions[i]}"></div>
                        `;
                    }
                }

                let equipmentHtml = '';
                if (hasEquipment) {
                    equipmentHtml += `<div class="flex flex-col gap-2 items-center ml-2">`;
                    if (build.item) {
                        equipmentHtml += `
                            <div class="w-[36px] h-[36px] rounded-md border border-amber-500/25 bg-slate-800/90 overflow-hidden flex items-center justify-center transition-transform hover:scale-110" title="${escapeHtml(build.item.name || '')}">
                                ${build.item.icon ? `<img src="${BASE}${escapeHtml(build.item.icon)}" alt="${escapeHtml(build.item.name || '')}" class="w-full h-full object-cover">` : `<i class="fas fa-box text-amber-500 text-xs"></i>`}
                            </div>
                        `;
                    }
                    const addons = build.addons || [];
                    if (addons.length > 0) {
                        equipmentHtml += `<div class="flex gap-2 justify-center">`;
                        addons.slice(0, 2).forEach(addon => {
                            equipmentHtml += `
                                <div class="w-[36px] h-[36px] rounded-md border border-amber-500/25 bg-slate-800/90 overflow-hidden flex items-center justify-center transition-transform hover:scale-110" title="${escapeHtml(addon.name || '')}">
                                    ${addon.icon ? `<img src="${BASE}${escapeHtml(addon.icon)}" alt="${escapeHtml(addon.name || '')}" class="w-full h-full object-cover">` : `<i class="fas fa-cog text-slate-400 text-xs"></i>`}
                                </div>
                            `;
                        });
                        equipmentHtml += `</div>`;
                    }
                    equipmentHtml += `</div>`;
                }

                buildCard.innerHTML = `
                    <div class="absolute top-0 left-0 right-0 h-[3px] ${typeClass === 'survivor' ? 'bg-gradient-to-r from-emerald-500 to-emerald-400' : 'bg-gradient-to-r from-red-500 to-red-400'}"></div>
                    
                    <div class="p-4 sm:p-5 flex flex-col gap-3.5 flex-1 relative justify-center">
                        ${hasCharacter ? `<img src="${BASE}${escapeHtml(build.character.icon)}" alt="" class="absolute bottom-0 right-0 w-[130px] h-[130px] object-contain opacity-35 pointer-events-none z-0">` : ''}
                        
                        <div class="flex justify-between items-start gap-2 relative z-10">
                            <h2 class="text-[1.05rem] font-bold text-slate-100 leading-tight flex-1 m-0">${escapeHtml(build.title || 'Untitled')}</h2>
                            <span class="px-2.5 py-1 rounded-full text-[0.7rem] font-bold tracking-wider whitespace-nowrap shrink-0 border ${typeClass === 'survivor' ? 'bg-emerald-500/15 text-emerald-500 border-emerald-500/30' : 'bg-red-500/15 text-red-500 border-red-500/30'}">${typeLabel}</span>
                            ${visibilityBadgeHtml}
                        </div>

                        ${build.character ? `
                            <div class="flex items-center gap-2.5 text-[0.82rem] text-slate-400 relative z-10">
                                ${build.character.icon ? `<img src="${BASE}${escapeHtml(build.character.icon)}" alt="${escapeHtml(build.character.name)}" class="w-7 h-7 rounded-md object-cover border border-indigo-500/25">` : ''}
                                <span>${escapeHtml(build.character.name)}</span>
                            </div>
                        ` : ''}

                        ${build.description ? `<p class="text-slate-500 text-[0.82rem] leading-relaxed line-clamp-2 relative z-10 m-0">${escapeHtml(build.description)}</p>` : ''}

                        <div class="flex gap-6 items-center relative z-10 mt-2 ${!hasCharacter ? 'justify-center' : ''}">
                            <div class="relative shrink-0" style="width: ${dSize}px; height: ${dSize}px;">
                                ${perksHtml}
                            </div>
                            ${equipmentHtml}
                        </div>
                    </div>

                    <div class="flex justify-between items-center py-3 px-5 border-t border-indigo-500/10 bg-slate-900/40 relative z-10">
                        <div class="flex gap-3.5 text-slate-500 text-xs">
                            ${dateLabel ? `<span class="flex items-center gap-1.5"><i class="fas fa-calendar-alt"></i> ${dateLabel}</span>` : ''}
                        </div>
                        <div class="flex gap-2">
                            <a href="${BASE}/build/${build.id}" class="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-indigo-500/15 text-indigo-400 text-xs font-semibold no-underline border border-indigo-500/20 transition-colors hover:bg-indigo-500/25 hover:text-indigo-300" title="View"><i class="fas fa-eye"></i><span class="hidden sm:inline ml-1">View</span></a>
                        </div>
                    </div>
                `;
                buildsGrid.appendChild(buildCard);
            });

        }
    } catch (err) {
        console.error('Erreur lors du chargement des détails du profil:', err);
    }
});

function escapeHtml(text) {
    if (!text) return '';
    const map = {
        '&': '&amp;',
        '<': '&lt;',
        '>': '&gt;',
        '"': '&quot;',
        "'": '&#039;'
    };
    return text.replace(/[&<>"']/g, m => map[m]);
}

