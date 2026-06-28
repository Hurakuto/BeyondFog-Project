document.addEventListener('DOMContentLoaded', async () => {
    const buildTitle = document.getElementById('buildTitle');
    const buildDescription = document.getElementById('buildDescription');
    const buildCharacterContainer = document.getElementById('buildCharacterContainer');
    const buildCharacter = document.getElementById('buildCharacter');
    const buildCreator = document.getElementById('buildCreator');
    const buildTeamContainer = document.getElementById('buildTeamContainer');
    const buildTeam = document.getElementById('buildTeam');
    const buildCreatedAt = document.getElementById('buildCreatedAt');
    const perksContainer = document.getElementById('perksContainer');
    const addonsContainer = document.getElementById('addonsContainer');
    const favoriteBtn = document.getElementById('favoriteBtn');
    const editBtn = document.getElementById('editBtn');
    const deleteBtn = document.getElementById('deleteBtn');
    const commentsList = document.getElementById('commentsList');
    const commentText = document.getElementById('commentText');
    const postCommentBtn = document.getElementById('postCommentBtn');

    // Calcul du basePath
    if (typeof window.basePath === 'undefined') {
        const pathParts = window.location.pathname.split('/');
        const beyondFogIndex = pathParts.indexOf('BeyondFog');
        window.basePath = beyondFogIndex !== -1
            ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
            : '';
    }
    const BASE = window.basePath;

    // Récupérer l'ID du build depuis l'URL
    const urlParams = new URLSearchParams(window.location.search);
    let buildId = urlParams.get('id');

    // Alternative si l'ID est passé dans le chemin de l'URL (/build/id)
    if (!buildId) {
        const pathParts = window.location.pathname.split('/');
        const buildIndex = pathParts.indexOf('build');
        if (buildIndex !== -1 && pathParts[buildIndex + 1]) {
            buildId = pathParts[buildIndex + 1];
        }
    }

    if (!buildId) {
        showAlert('danger', 'Build not found');
        return;
    }

    // Charger les détails du build
    await loadBuildDetails();

    // Event listeners
    favoriteBtn.addEventListener('click', toggleFavorite);
    editBtn.addEventListener('click', editBuild);
    deleteBtn.addEventListener('click', deleteBuild);
    postCommentBtn.addEventListener('click', postComment);

    async function loadBuildDetails() {
        try {
            const response = await fetch(BASE + `/api/build/${buildId}`);
            const result = await response.json();

            if (!response.ok) {
                showAlert('danger', 'Error loading the build');
                return;
            }

            const build = result.build;
            
            // Initialiser l'état du favori
            try {
                const favRes = await fetch(BASE + `/api/favorites/${buildId}`);
                const favData = await favRes.json();
                if (favData.isFavorite) {
                    favoriteBtn.classList.remove('btn-outline-danger');
                    favoriteBtn.classList.add('btn-danger');
                    favoriteBtn.innerHTML = '<i class="fas fa-heart"></i> Remove from favorites';
                }
            } catch (e) {
                console.error('Erreur chargement favori', e);
            }
            buildTitle.textContent = build.title;
            buildDescription.textContent = build.description;
            if (build.character && build.character.trim() !== '') {
                buildCharacterContainer.style.display = 'flex';
                buildCharacter.textContent = build.character;
            } else {
                buildCharacterContainer.style.display = 'none';
            }
            buildCreator.innerHTML = '';
            const creatorLink = document.createElement('a');
            creatorLink.href = BASE + '/profile/' + build.user_id;
            creatorLink.style.color = '#ff4d4d';
            creatorLink.style.textDecoration = 'none';
            creatorLink.style.fontWeight = '600';
            creatorLink.style.transition = 'opacity 0.2s';
            creatorLink.textContent = build.creator || 'Unknown';
            creatorLink.addEventListener('mouseover', () => creatorLink.style.opacity = '0.8');
            creatorLink.addEventListener('mouseout', () => creatorLink.style.opacity = '1');
            buildCreator.appendChild(creatorLink);

            buildCreatedAt.textContent = new Date(build.created_at).toLocaleDateString('en-GB');

            if (build.visibility === 'team' && build.team_name) {
                buildTeamContainer.style.display = 'flex';
                buildTeam.textContent = build.team_name;
            } else {
                buildTeamContainer.style.display = 'none';
            }

            // Charger les tags
            const buildTags = document.getElementById('buildTags');
            if (buildTags && build.tags && build.tags.length > 0) {
                build.tags.forEach(tag => {
                    const tagEl = document.createElement('span');
                    tagEl.className = 'px-2 py-1 bg-accent/20 border border-accent text-accent rounded-full text-xs font-semibold';
                    tagEl.textContent = tag.name;
                    buildTags.appendChild(tagEl);
                });
            }

            // Helper pour générer les cartes
            function createCard(entity, type, extraClasses = '') {
                const iconPath = entity.icon ? (entity.icon.startsWith('/frontend/') ? BASE + entity.icon : `${BASE}/frontend/assets/${type}/${build.build_type}/${entity.icon}`) : '';
                const card = document.createElement('div');
                card.className = `relative flex flex-col items-center justify-center bg-[rgba(15,23,42,0.5)] border border-[rgba(255,255,255,0.08)] rounded-xl p-2 transition-all duration-200 hover:-translate-y-1 hover:border-accent ${extraClasses}`;
                card.innerHTML = `
                    <div class="w-full h-full flex items-center justify-center pb-4">
                        ${iconPath ? `<img src="${iconPath}" alt="${entity.name}" class="max-w-[80%] max-h-[80%] object-contain drop-shadow-[0_0_8px_rgba(0,0,0,0.5)]">` : ''}
                    </div>
                    <h6 class="absolute bottom-1 left-0 right-0 text-white font-bold text-[10px] md:text-xs text-center truncate px-1 m-0 leading-tight">${entity.name}</h6>
                `;
                return card;
            }

            // Afficher l'Item pour les Survivants (même s'il n'y en a pas)
            const equipmentWrapper = document.getElementById('equipmentWrapper');
            const addonsCard = document.getElementById('addonsCard');
            if (build.build_type === 'survivor') {
                equipmentWrapper.className = 'grid grid-cols-1 md:grid-cols-3 gap-4';
                const itemSection = document.createElement('div');
                itemSection.className = 'bg-[rgba(30,41,59,0.7)] backdrop-blur-md border border-white/10 rounded-2xl shadow-xl overflow-hidden h-full flex flex-col';
                itemSection.innerHTML = `
                    <div class="bg-[rgba(15,23,42,0.4)] border-b border-white/10 px-6 py-4">
                        <h5 class="text-lg font-bold text-[#ff4d4d] uppercase tracking-wider m-0">Item</h5>
                    </div>
                    <div class="p-6 flex justify-center items-center flex-grow">
                        <div id="itemContainer" class="flex flex-wrap justify-center items-center gap-4 w-full h-full"></div>
                    </div>
                `;
                equipmentWrapper.insertBefore(itemSection, addonsCard);
                
                const itemContainer = document.getElementById('itemContainer');
                
                if (build.item) {
                    const itemIconPath = build.item.icon ? (build.item.icon.startsWith('/frontend/') ? BASE + build.item.icon : `${BASE}/frontend/assets/items/${build.item.icon}`) : '';
                    const itemCard = document.createElement('div');
                    itemCard.className = `relative flex flex-col items-center justify-center bg-[rgba(15,23,42,0.5)] border border-[rgba(255,255,255,0.08)] rounded-xl p-2 transition-all duration-200 hover:-translate-y-1 hover:border-accent w-24 h-24 md:w-28 md:h-28`;
                    itemCard.innerHTML = `
                        <div class="w-full h-full flex items-center justify-center pb-4">
                            ${itemIconPath ? `<img src="${itemIconPath}" alt="${build.item.name}" class="max-w-[80%] max-h-[80%] object-contain drop-shadow-[0_0_8px_rgba(0,0,0,0.5)]">` : ''}
                        </div>
                        <h6 class="absolute bottom-1 left-0 right-0 text-white font-bold text-[10px] md:text-xs text-center truncate px-1 m-0 leading-tight">${build.item.name}</h6>
                    `;
                    itemContainer.appendChild(itemCard);
                } else {
                    itemContainer.innerHTML = '<p class="text-[#999] col-span-full">No item selected.</p>';
                }
            } else {
                equipmentWrapper.className = 'grid grid-cols-1 md:grid-cols-2 gap-4';
            }

            // Charger les avantages avec icônes
            perksContainer.className = 'grid grid-cols-2 md:grid-cols-4 gap-4';
            perksContainer.innerHTML = '';
            if (build.perks && build.perks.length > 0) {
                build.perks.forEach(perk => {
                    perksContainer.appendChild(createCard(perk, 'perks', 'w-full aspect-square'));
                });
            } else {
                perksContainer.innerHTML = '<p class="text-[#999] col-span-full">No perks selected.</p>';
            }

            // Charger les addons avec icônes (plus petits)
            addonsContainer.className = 'flex flex-wrap justify-center items-center gap-4 w-full';
            addonsContainer.innerHTML = '';
            if (build.addons && build.addons.length > 0) {
                build.addons.forEach(addon => {
                    addonsContainer.appendChild(createCard(addon, 'addons', 'w-24 h-24 md:w-28 md:h-28'));
                });
            } else {
                addonsContainer.innerHTML = '<p class="text-[#999] col-span-full">No addon selected.</p>';
            }

            // Charger l'offering
            const offeringSection = document.createElement('div');
            offeringSection.className = 'bg-[rgba(30,41,59,0.7)] backdrop-blur-md border border-white/10 rounded-2xl shadow-xl overflow-hidden h-full flex flex-col';
            offeringSection.innerHTML = `
                <div class="bg-[rgba(15,23,42,0.4)] border-b border-white/10 px-6 py-4">
                    <h5 class="text-lg font-bold text-[#ff4d4d] uppercase tracking-wider m-0">Offering</h5>
                </div>
                <div class="p-6 flex justify-center items-center flex-grow">
                    <div id="offeringContainer" class="flex flex-wrap justify-center items-center gap-4 w-full h-full"></div>
                </div>
            `;
            equipmentWrapper.appendChild(offeringSection);
            
            const offeringContainer = document.getElementById('offeringContainer');
            
            if (build.offering) {
                const offIconPath = build.offering.icon ? (build.offering.icon.startsWith('/frontend/') ? BASE + build.offering.icon : `${BASE}/frontend/assets/offerings/${build.offering.icon}`) : '';
                const offCard = document.createElement('div');
                offCard.className = `relative flex flex-col items-center justify-center bg-[rgba(15,23,42,0.5)] border border-[rgba(255,255,255,0.08)] rounded-xl p-2 transition-all duration-200 hover:-translate-y-1 hover:border-accent w-24 h-24 md:w-28 md:h-28`;
                offCard.innerHTML = `
                    <div class="w-full h-full flex items-center justify-center pb-4">
                        ${offIconPath ? `<img src="${offIconPath}" alt="${build.offering.name}" class="max-w-[80%] max-h-[80%] object-contain drop-shadow-[0_0_8px_rgba(0,0,0,0.5)]">` : ''}
                    </div>
                    <h6 class="absolute bottom-1 left-0 right-0 text-white font-bold text-[10px] md:text-xs text-center truncate px-1 m-0 leading-tight">${build.offering.name}</h6>
                `;
                offeringContainer.appendChild(offCard);
            } else {
                offeringContainer.innerHTML = '<p class="text-[#999] col-span-full">No offering selected.</p>';
            }

            // Analyze synergies
            if (build.perks && build.perks.length > 0) {
                document.getElementById('synergyCard').style.display = 'block';
                await analyzeSynergies(build.perks.map(p => p.id), build.build_type);
            }

            // Charger les commentaires
            await loadComments();
        } catch (error) {
            showAlert('danger', 'Error: ' + error.message);
        }
    }

    async function loadComments() {
        try {
            const res = await fetch(BASE + `/api/comments/build/${buildId}`);
            const data = await res.json();
            if (res.ok) {
                commentsList.innerHTML = '';
                if (data.comments && data.comments.length > 0) {
                    const sortedComments = [...data.comments].sort((a, b) => new Date(b.created_at) - new Date(a.created_at));
                    sortedComments.forEach(c => {
                        const div = document.createElement('div');
                        div.className = 'mb-3 pb-3 border-b border-[#444]';
                        let avatarPath = `${BASE}/frontend/assets/avatars/default_avatar.png`;
                        if (c.avatar && c.avatar !== 'default_avatar.png' && c.avatar !== 'default_avatar.webp') {
                            if (c.avatar.startsWith('http')) {
                                avatarPath = c.avatar;
                            } else if (c.avatar.startsWith('/')) {
                                avatarPath = c.avatar.startsWith(BASE) ? c.avatar : BASE + c.avatar;
                            } else if (c.avatar.startsWith('frontend/')) {
                                avatarPath = BASE + '/' + c.avatar;
                            } else {
                                avatarPath = `${BASE}/frontend/assets/avatars/${c.avatar}`;
                            }
                        }
                        
                        div.innerHTML = `
                            <div class="flex items-center gap-2 mb-2">
                                <img src="${avatarPath}" onerror="this.onerror=null; this.src='${BASE}/frontend/assets/avatars/default_avatar.png';" class="w-8 h-8 rounded-full object-cover">
                                <strong class="text-accent text-sm">${c.username}</strong>
                                <span class="text-xs text-[#999]">${new Date(c.created_at).toLocaleString('en-GB', { dateStyle: 'short', timeStyle: 'short' })}</span>
                            </div>
                            <p class="text-sm text-white m-0">${c.content.replace(/\n/g, '<br>')}</p>
                        `;
                        commentsList.appendChild(div);
                    });
                } else {
                    commentsList.innerHTML = '<p class="text-[#999] text-sm">No comments yet.</p>';
                }
            }
        } catch (e) {
            console.error('Erreur chargement commentaires', e);
        }
    }

    async function analyzeSynergies(perkIds, category) {
        const synergyScoreDisplay = document.getElementById('synergyScoreDisplay');
        const synergyProgressBar = document.getElementById('synergyProgressBar');
        const synergyDetailsList = document.getElementById('synergyDetailsList');
        const synergyRecommendations = document.getElementById('synergyRecommendations');
        
        if (!synergyScoreDisplay) return;

        try {
            const res = await fetch(BASE + '/api/build/analyze-synergy', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                credentials: 'include',
                body: JSON.stringify({ perkIds, category })
            });
            const data = await res.json();
            
            if (res.ok) {
                // Update score and bar
                synergyScoreDisplay.textContent = `${data.score} / 100`;
                synergyProgressBar.style.width = `${data.score}%`;
                
                // Color based on score
                synergyProgressBar.className = 'h-4 rounded-full transition-all duration-500 bg-gradient-to-r ';
                if (data.score >= 80) {
                    synergyProgressBar.className += 'from-green-500 to-green-400';
                } else if (data.score >= 50) {
                    synergyProgressBar.className += 'from-yellow-500 to-yellow-400';
                } else if (data.score >= 20) {
                    synergyProgressBar.className += 'from-orange-500 to-orange-400';
                } else {
                    synergyProgressBar.className += 'from-red-500 to-red-400';
                }

                // Update details
                synergyDetailsList.innerHTML = '';
                if (data.details && data.details.length > 0) {
                    data.details.forEach(detail => {
                        const li = document.createElement('li');
                        li.textContent = detail;
                        if (detail.includes('Anti-synergy')) {
                            li.className = 'text-red-400 font-semibold';
                        } else if (detail.includes('Synergy found')) {
                            li.className = 'text-green-400 font-semibold';
                        }
                        synergyDetailsList.appendChild(li);
                    });
                } else {
                    synergyDetailsList.innerHTML = '<li class="text-[#999]">No specific synergy detected.</li>';
                }

                // Update recommendations
                synergyRecommendations.innerHTML = '';
                if (data.recommendations && data.recommendations.length > 0) {
                    data.recommendations.forEach(rec => {
                        const recDiv = document.createElement('div');
                        recDiv.className = 'flex flex-col items-center bg-[rgba(15,23,42,0.5)] p-2 rounded border border-[rgba(255,255,255,0.08)] text-center transition-colors hover:border-accent';
                        const iconSrc = rec.icon ? (rec.icon.startsWith('/frontend/') ? BASE + rec.icon : `${BASE}/frontend/assets/perks/${category}/${rec.icon}`) : null;
                        recDiv.innerHTML = `
                            ${iconSrc ? `<img src="${iconSrc}" alt="${rec.name}" class="w-10 h-10 mb-1 object-contain drop-shadow-[0_0_4px_rgba(0,0,0,0.5)]">` : '<div class="w-10 h-10 mb-1 bg-gray-700 flex items-center justify-center text-xs text-gray-400">N/A</div>'}
                            <div class="text-[10px] text-[#aaa] truncate w-full" title="${rec.name}">${rec.name}</div>
                        `;
                        synergyRecommendations.appendChild(recDiv);
                    });
                } else {
                    synergyRecommendations.innerHTML = '<div class="text-xs text-[#666] col-span-3">No specific recommendations.</div>';
                }
            }
        } catch (err) {
            console.error('Error analyzing synergies:', err);
        }
    }

    async function toggleFavorite() {
        try {
            const res = await fetch(BASE + `/api/favorites/${buildId}`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                credentials: 'include'
            });
            const data = await res.json();
            if (res.ok) {
                if (data.isFavorite) {
                    favoriteBtn.classList.remove('btn-outline-danger');
                    favoriteBtn.classList.add('btn-danger');
                    favoriteBtn.innerHTML = '<i class="fas fa-heart"></i> Remove from favorites';
                } else {
                    favoriteBtn.classList.add('btn-outline-danger');
                    favoriteBtn.classList.remove('btn-danger');
                    favoriteBtn.innerHTML = '<i class="fas fa-heart"></i> Add to favorites';
                }
            } else {
                showAlert('danger', data.error || 'You must be logged in.');
            }
        } catch (e) {
            showAlert('danger', 'Network error.');
        }
    }

    function editBuild() {
        window.location.href = BASE + `/edit-build/${buildId}`;
    }

    async function deleteBuild() {
        if (!confirm('Are you sure you want to delete this build?')) return;

        try {
            const response = await fetch(BASE + `/api/build/${buildId}`, {
                method: 'DELETE'
            });

            const result = await response.json();

            if (!response.ok) {
                showAlert('danger', result.error || 'Error while deleting');
                return;
            }

            showAlert('success', 'Build deleted successfully');
            setTimeout(() => {
                window.location.href = BASE + '/my-builds';
            }, 1000);
        } catch (error) {
            showAlert('danger', 'Error: ' + error.message);
        }
    }

    async function postComment() {
        const content = commentText.value.trim();
        if (!content) return;

        try {
            const res = await fetch(BASE + '/api/comments', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                credentials: 'include',
                body: JSON.stringify({ build_id: buildId, content: content })
            });
            const data = await res.json();
            if (res.ok) {
                commentText.value = '';
                await loadComments();
            } else {
                showAlert('danger', data.error || 'You must be logged in.');
            }
        } catch (e) {
            showAlert('danger', 'Network error.');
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
