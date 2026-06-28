document.addEventListener('DOMContentLoaded', () => {
    const searchInput = document.getElementById('globalSearchInput');
    const searchResults = document.getElementById('globalSearchResults');

    if (!searchInput || !searchResults) return;

    let debounceTimer;

    // Submit on Enter key → full results page
    searchInput.addEventListener('keydown', (e) => {
        if (e.key === 'Enter') {
            const query = searchInput.value.trim();
            if (query.length >= 1) {
                window.location.href = `${window.basePath}/builds?search=${encodeURIComponent(query)}`;
            }
        }
    });

    searchInput.addEventListener('input', (e) => {
        clearTimeout(debounceTimer);
        const query = e.target.value.trim();

        if (query.length < 2) {
            searchResults.classList.add('hidden');
            searchResults.innerHTML = '';
            return;
        }

        // Show loading state
        searchResults.classList.remove('hidden');
        searchResults.innerHTML = '<div class="p-4 text-center text-sm text-gray-400"><i class="fas fa-spinner fa-spin mr-2"></i>Searching...</div>';

        debounceTimer = setTimeout(async () => {
            try {
                const response = await fetch(`${window.basePath}/api/search?q=${encodeURIComponent(query)}`);
                if (response.ok) {
                    const data = await response.json();
                    renderResults(data, query);
                } else {
                    searchResults.innerHTML = '<div class="p-4 text-center text-sm text-red-400">Erreur lors de la recherche.</div>';
                }
            } catch (error) {
                console.error('Erreur lors de la recherche:', error);
                searchResults.innerHTML = '<div class="p-4 text-center text-sm text-red-400">Erreur de connexion.</div>';
            }
        }, 300);
    });

    // Close results when clicking outside
    document.addEventListener('click', (e) => {
        if (!searchInput.contains(e.target) && !searchResults.contains(e.target)) {
            searchResults.classList.add('hidden');
        }
    });

    // Re-open results when focusing on input if it has content
    searchInput.addEventListener('focus', () => {
        if (searchInput.value.trim().length >= 2 && searchResults.innerHTML.trim() !== '') {
            searchResults.classList.remove('hidden');
        }
    });

    function renderResults(data, query) {
        let html = '';
        const { users, teams, perks, builds } = data;
        let hasResults = false;

        if (users && users.length > 0) {
            hasResults = true;
            html += '<div class="p-2">';
            html += '<h4 class="text-xs font-bold text-gray-400 uppercase tracking-wider mb-2 px-2">Players</h4>';
            users.forEach(user => {
                const avatarSrc = user.avatar
                    ? `${window.basePath}/frontend/assets/avatars/${user.avatar}`
                    : `${window.basePath}/frontend/assets/avatars/default_avatar.png`;
                html += `
                    <a href="${window.basePath}/profile/${user.id}" class="flex items-center gap-3 p-2 hover:bg-white/5 rounded-lg transition-colors">
                        <img src="${avatarSrc}" onerror="this.src='${window.basePath}/frontend/assets/avatars/default_avatar.png'" class="w-8 h-8 rounded-full object-cover">
                        <span class="text-white text-sm font-medium">${user.username}</span>
                    </a>
                `;
            });
            html += '</div>';
        }

        if (teams && teams.length > 0) {
            if (hasResults) html += '<hr class="border-gray-700 mx-2">';
            hasResults = true;
            html += '<div class="p-2">';
            html += '<h4 class="text-xs font-bold text-gray-400 uppercase tracking-wider mb-2 px-2">Teams</h4>';
            teams.forEach(team => {
                html += `
                    <a href="${window.basePath}/teams/${team.id}" class="flex items-center gap-3 p-2 hover:bg-white/5 rounded-lg transition-colors">
                        <div class="w-8 h-8 bg-gray-800 rounded flex items-center justify-center text-xs font-bold text-gray-400">
                            ${team.name.substring(0, 2).toUpperCase()}
                        </div>
                        <span class="text-white text-sm font-medium">${team.name}</span>
                    </a>
                `;
            });
            html += '</div>';
        }

        if (perks && perks.length > 0) {
            if (hasResults) html += '<hr class="border-gray-700 mx-2">';
            hasResults = true;
            html += '<div class="p-2">';
            html += '<h4 class="text-xs font-bold text-gray-400 uppercase tracking-wider mb-2 px-2">Perks</h4>';
            perks.forEach(perk => {
                const colorClass = (perk.category && perk.category.toLowerCase() === 'killer') ? 'text-killer' : 'text-primary';
                html += `
                    <a href="${window.basePath}/builds?perk=${perk.id}" class="flex items-center gap-3 p-2 hover:bg-white/5 rounded-lg transition-colors">
                        <div class="w-8 h-8 bg-secondary-dark rounded border border-gray-700 p-1 flex items-center justify-center">
                            <img src="${window.basePath}/frontend/assets/perks/${perk.icon}" class="w-full h-full object-contain" onerror="this.src='${window.basePath}/frontend/assets/default-images/default-perk.png'">
                        </div>
                        <span class="text-sm font-medium ${colorClass}">${perk.name}</span>
                    </a>
                `;
            });
            html += '</div>';
        }

        if (builds && builds.length > 0) {
            if (hasResults) html += '<hr class="border-gray-700 mx-2">';
            hasResults = true;
            html += '<div class="p-2">';
            html += '<h4 class="text-xs font-bold text-gray-400 uppercase tracking-wider mb-2 px-2">Builds</h4>';
            builds.forEach(build => {
                const badgeClass = build.build_type === 'killer' ? 'bg-killer/20 text-killer' : 'bg-primary/20 text-primary';
                html += `
                    <a href="${window.basePath}/build/${build.id}" class="flex flex-col gap-1 p-2 hover:bg-white/5 rounded-lg transition-colors">
                        <div class="flex justify-between items-center">
                            <span class="text-white text-sm font-medium truncate">${build.title}</span>
                            <span class="text-xs px-1.5 py-0.5 rounded ${badgeClass}">${build.build_type}</span>
                        </div>
                        <div class="flex justify-between items-center text-xs text-gray-400">
                            <span>By ${build.creator || 'Unknown'}</span>
                            <span><i class="fas fa-heart text-killer"></i> ${build.favorite_count || 0}</span>
                        </div>
                    </a>
                `;
            });
            html += '</div>';
        }

        if (!hasResults) {
            html = `<div class="p-4 text-center text-sm text-gray-400">No results for "${query}".</div>`;
        }

        // "See all results" footer
        html += `
            <div class="border-t border-gray-700 p-2">
                <a href="${window.basePath}/builds?search=${encodeURIComponent(query)}" class="flex items-center justify-center gap-2 w-full py-2 text-xs font-semibold text-primary hover:text-white hover:bg-primary/10 rounded-lg transition-colors">
                    <i class="fas fa-search"></i>
                    See all results for "${query}"
                </a>
            </div>
        `;

        searchResults.innerHTML = html;
        searchResults.classList.remove('hidden');
    }
});
