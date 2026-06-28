document.addEventListener('DOMContentLoaded', async function () {
    // Calcul du basePath
    if (typeof window.basePath === 'undefined') {
        const pathParts = window.location.pathname.split('/');
        const beyondFogIndex = pathParts.indexOf('BeyondFog');
        window.basePath = beyondFogIndex !== -1
            ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
            : '';
    }
    const BASE = window.basePath;

    // ── Data storage ────────────────────────────────────────────────────────
    let allPerks = [], allCharacters = [], allItems = [], allAddons = [], allOfferings = [];
    let selectedPerks = {};      // { slotIndex: { id, name, icon } }
    let selectedAddons = {};     // { slotIndex: { id, name, icon } }
    let selectedItem = null;     // { id, name, icon, item_type_id }
    let selectedOffering = null; // { id, name, icon }
    let userTeams = [];
    let allTags = [];
    let selectedTagIds = [];

    // ── Fetch all data in parallel ────────────────────────────────────────
    try {
        const [perksRes, charsRes, itemsRes, addonsRes, offeringsRes, tagsRes] = await Promise.all([
            fetch(BASE + '/api/perks'),
            fetch(BASE + '/api/characters'),
            fetch(BASE + '/api/items'),
            fetch(BASE + '/api/addons'),
            fetch(BASE + '/api/offerings'),
            fetch(BASE + '/api/tags')
        ]);
        allPerks      = perksRes.ok      ? (await perksRes.json()).perks           : [];
        allCharacters = charsRes.ok      ? (await charsRes.json()).characters      : [];
        allItems      = itemsRes.ok      ? (await itemsRes.json()).items           : [];
        allAddons     = addonsRes.ok     ? (await addonsRes.json()).addons         : [];
        allOfferings  = offeringsRes.ok  ? (await offeringsRes.json()).offerings   : [];
        allTags       = tagsRes.ok       ? (await tagsRes.json()).tags             : [];

        // Fetch teams
        const teamsRes = await fetch(BASE + '/api/user/teams', { credentials: 'include' });
        if (teamsRes.ok) {
            const teamsData = await teamsRes.json();
            userTeams = teamsData.teams || [];
        }
    } catch (e) {
        console.error('Error loading data:', e);
    }

    // ── Références aux éléments du formulaire ──────────────────────────────
    const buildTypeSelect = document.querySelector('[name="build_type"]');
    const characterSelect = document.getElementById('characterSelect');
    const perkSlots = document.getElementById('perkSlots');
    const addonSlots = document.getElementById('addonSlots');
    const itemSelectorContainer = document.getElementById('itemSelectorContainer');
    const itemSlot = document.getElementById('itemSlot');
    const addonSelectorContainer = document.getElementById('addonSelectorContainer');
    const offeringSlot = document.getElementById('offeringSlot');
    const tagsContainer = document.getElementById('tagsContainer');
    const newTagInput = document.getElementById('newTagInput');
    const addTagBtn = document.getElementById('addTagBtn');
    
    // Modal elements
    const perkModal = document.getElementById('perkModal');
    const modalPerkGrid = document.getElementById('modalPerkGrid');
    const modalPerkSearch = document.getElementById('modalPerkSearch');

    const itemModal = document.getElementById('itemModal');
    const modalItemGrid = document.getElementById('modalItemGrid');
    const modalItemSearch = document.getElementById('modalItemSearch');

    const addonModal = document.getElementById('addonModal');
    const modalAddonGrid = document.getElementById('modalAddonGrid');
    const modalAddonSearch = document.getElementById('modalAddonSearch');

    const offeringModal = document.getElementById('offeringModal');
    const modalOfferingGrid = document.getElementById('modalOfferingGrid');
    const modalOfferingSearch = document.getElementById('modalOfferingSearch');

    let currentPerkSlotIndex = null;  // Suivi du slot en cours de sélection
    let currentAddonSlotIndex = null; // Suivi du slot d'addon en cours de sélection

    // ── Synergy Analysis ─────────────────────────────────────────────────────
    async function analyzeSynergies() {
        const perkIds = Object.values(selectedPerks).map(p => parseInt(p.id));
        const category = buildTypeSelect.value;
        const synergyScoreDisplay = document.getElementById('synergyScoreDisplay');
        const synergyProgressBar = document.getElementById('synergyProgressBar');
        const synergyDetailsList = document.getElementById('synergyDetailsList');
        const synergyRecommendations = document.getElementById('synergyRecommendations');
        
        if (!synergyScoreDisplay) return;

        if (perkIds.length === 0) {
            synergyScoreDisplay.textContent = '0 / 100';
            synergyProgressBar.style.width = '0%';
            synergyProgressBar.className = 'bg-gradient-to-r h-4 rounded-full transition-all duration-500 from-gray-500 to-gray-400';
            synergyDetailsList.innerHTML = '<li>Select perks to analyze synergies</li>';
            synergyRecommendations.innerHTML = '<div class="text-xs text-[#666] col-span-3">Add perks to get recommendations.</div>';
            return;
        }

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

                // Update recommendations
                synergyRecommendations.innerHTML = '';
                if (data.recommendations && data.recommendations.length > 0) {
                    data.recommendations.forEach(rec => {
                        const recDiv = document.createElement('div');
                        recDiv.className = 'flex flex-col items-center bg-primary-dark p-2 rounded border border-[#444] text-center';
                        const iconSrc = rec.icon ? (rec.icon.startsWith('/frontend/') ? BASE + rec.icon : `${BASE}/frontend/assets/perks/${category}/${rec.icon}`) : null;
                        recDiv.innerHTML = `
                            ${iconSrc ? `<img src="${iconSrc}" alt="${rec.name}" class="w-16 h-16 sm:w-20 sm:h-20 mb-2 object-cover">` : '<div class="w-16 h-16 sm:w-20 sm:h-20 mb-2 bg-gray-700"></div>'}
                            <div class="text-xs text-[#aaa] truncate w-full">${rec.name}</div>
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

    // ── Initialiser les 4 slots de perks ──────────────────────────────────
    function initializePerkSlots() {
        perkSlots.innerHTML = '';
        for (let i = 0; i < 4; i++) {
            const slot = document.createElement('div');
            slot.className = 'slot';
            slot.dataset.type = 'perk';
            slot.dataset.index = i;
            slot.innerHTML = `<div class="slot-label">Perk ${i + 1}</div>`;
            setupDropZone(slot);
            perkSlots.appendChild(slot);
        }
    }

    // ── Initialiser les 2 slots d'addons ──────────────────────────────────
    function initializeAddonSlots() {
        addonSlots.innerHTML = '';
        for (let i = 0; i < 2; i++) {
            const slot = document.createElement('div');
            slot.className = 'slot';
            slot.dataset.type = 'addon';
            slot.dataset.index = i;
            slot.innerHTML = `<div class="slot-label">Addon ${i + 1}</div>`;
            setupDropZone(slot);
            addonSlots.appendChild(slot);
        }
    }

    // ── Peupler la grille modale de perks ──────────────────────────────────
    function populateModalPerkGrid() {
        const role = buildTypeSelect.value;
        const searchTerm = modalPerkSearch.value.toLowerCase();
        // Collect already-selected perk IDs (exclude the current slot being edited)
        const selectedPerkIds = Object.entries(selectedPerks)
            .filter(([idx]) => parseInt(idx) !== currentPerkSlotIndex)
            .map(([, p]) => p.id);
        const filtered = allPerks.filter(p =>
            p.role === role &&
            p.name.toLowerCase().includes(searchTerm) &&
            !selectedPerkIds.includes(p.id)
        );
        
        modalPerkGrid.innerHTML = '';
        filtered.forEach(perk => {
            const item = document.createElement('div');
            item.className = 'modal-item';
            item.dataset.id = perk.id;
            item.dataset.type = 'perk';
            item.innerHTML = `
                ${perk.icon ? `<img src="${perk.icon.startsWith('/frontend/') ? BASE + perk.icon : `${BASE}/frontend/assets/perks/${role}/${perk.icon}`}" alt="${perk.name}">` : '<div style="color: #999;">No Icon</div>'}
                <div class="modal-item-name">${perk.name}</div>
            `;
            item.addEventListener('click', () => selectPerkFromModal(perk));
            modalPerkGrid.appendChild(item);
        });
    }

    // ── Peupler la grille modale d'items ─────────────────────────────────────
    function populateModalItemGrid() {
        const searchTerm = modalItemSearch.value.toLowerCase();
        const filtered = allItems.filter(item => item.name.toLowerCase().includes(searchTerm));

        modalItemGrid.innerHTML = '';
        filtered.forEach(item => {
            const div = document.createElement('div');
            div.className = 'modal-item';
            div.dataset.id = item.id;
            div.dataset.type = 'item';
            div.innerHTML = `
                ${item.icon ? `<img src="${item.icon.startsWith('/frontend/') ? BASE + item.icon : `${BASE}/frontend/assets/items/${item.icon}`}" alt="${item.name}">` : '<div style="color: #999;">No Icon</div>'}
                <div class="modal-item-name">${item.name}</div>
            `;
            div.addEventListener('click', () => selectItemFromModal(item));
            modalItemGrid.appendChild(div);
        });
    }

    // ── Peupler la grille modale d'addons ────────────────────────────────────
    function populateModalAddonGrid() {
        const role = buildTypeSelect.value;
        const charId = parseInt(characterSelect.value) || null;
        const itemTypeId = selectedItem ? selectedItem.item_type_id : null;
        const searchTerm = modalAddonSearch.value.toLowerCase();

        // Collect already-selected addon IDs (exclude the current slot being edited)
        const selectedAddonIds = Object.entries(selectedAddons)
            .filter(([idx]) => parseInt(idx) !== currentAddonSlotIndex)
            .map(([, a]) => a.id);

        let filtered = allAddons.filter(a =>
            a.role === role &&
            a.name.toLowerCase().includes(searchTerm) &&
            !selectedAddonIds.includes(a.id)
        );

        if (role === 'killer' && charId) {
            filtered = filtered.filter(a => a.character_id === charId || a.character_id === null);
        }
        if (role === 'survivor' && itemTypeId) {
            filtered = filtered.filter(a => a.item_type_id === itemTypeId || a.item_type_id === null);
        }

        modalAddonGrid.innerHTML = '';
        filtered.forEach(addon => {
            const div = document.createElement('div');
            div.className = 'modal-item';
            div.dataset.id = addon.id;
            div.dataset.type = 'addon';
            div.innerHTML = `
                ${addon.icon ? `<img src="${addon.icon.startsWith('/frontend/') ? BASE + addon.icon : `${BASE}/frontend/assets/addons/${role}/${addon.icon}`}" alt="${addon.name}">` : '<div style="color: #999;">No Icon</div>'}
                <div class="modal-item-name">${addon.name}</div>
            `;
            div.addEventListener('click', () => selectAddonFromModal(addon));
            modalAddonGrid.appendChild(div);
        });
    }

    // ── Peupler la grille modale d'offerings ──────────────────────────────────
    function populateModalOfferingGrid() {
        const role = buildTypeSelect.value;
        const searchTerm = modalOfferingSearch.value.toLowerCase();
        const filtered = allOfferings.filter(o =>
            o.name.toLowerCase().includes(searchTerm) &&
            (!o.role || o.role === role)
        );

        modalOfferingGrid.innerHTML = '';
        filtered.forEach(offering => {
            const div = document.createElement('div');
            div.className = 'modal-item';
            div.dataset.id = offering.id;
            div.dataset.type = 'offering';
            div.innerHTML = `
                ${offering.icon ? `<img src="${offering.icon.startsWith('/frontend/') ? BASE + offering.icon : `${BASE}/frontend/assets/offerings/${offering.icon}`}" alt="${offering.name}">` : '<div style="color: #999;">No Icon</div>'}
                <div class="modal-item-name">${offering.name}</div>
            `;
            div.addEventListener('click', () => selectOfferingFromModal(offering));
            modalOfferingGrid.appendChild(div);
        });
    }

    function openOfferingModal() {
        populateModalOfferingGrid();
        offeringModal.classList.add('active');
    }

    window.closeOfferingModal = function() {
        offeringModal.classList.remove('active');
    };

    function selectOfferingFromModal(offering) {
        selectedOffering = {
            id: offering.id,
            name: offering.name,
            icon: offering.icon ? (offering.icon.startsWith('/frontend/') ? BASE + offering.icon : `${BASE}/frontend/assets/offerings/${offering.icon}`) : null
        };

        renderSlot(offeringSlot);
        closeOfferingModal();
    }

    // ── Peupler le select de personnages ─────────────────────────────────────
    function populateCharacters() {
        const role = buildTypeSelect.value;
        const filtered = allCharacters.filter(c => c.role === role);
        characterSelect.innerHTML = '<option value="">-- Aucun personnage --</option>';
        filtered.forEach(char => {
            const opt = document.createElement('option');
            opt.value = char.id;
            opt.textContent = char.name;
            characterSelect.appendChild(opt);
        });
    }

    // ── Peupler le select des équipes ────────────────────────────────────────
    const teamSelect = document.getElementById('teamSelect');
    function populateTeams() {
        if (!teamSelect) return;
        teamSelect.innerHTML = '<option value="">-- Sélectionner une équipe --</option>';
        userTeams.forEach(team => {
            const opt = document.createElement('option');
            opt.value = team.id;
            opt.textContent = team.name;
            teamSelect.appendChild(opt);
        });
    }

    // ── Gérer les Tags ───────────────────────────────────────────────────────
    function renderTags() {
        if (!tagsContainer) return;
        tagsContainer.innerHTML = '';
        allTags.forEach(tag => {
            const isSelected = selectedTagIds.includes(tag.id);
            const tagEl = document.createElement('div');
            tagEl.className = `cursor-pointer px-3 py-1 rounded-full text-xs font-semibold border transition-colors duration-200 
                ${isSelected ? 'bg-accent text-white border-accent' : 'bg-transparent text-[#aaa] border-[#444] hover:border-accent hover:text-white'}`;
            tagEl.textContent = tag.name;
            tagEl.addEventListener('click', () => {
                if (isSelected) {
                    selectedTagIds = selectedTagIds.filter(id => id !== tag.id);
                } else {
                    selectedTagIds.push(tag.id);
                }
                renderTags();
            });
            tagsContainer.appendChild(tagEl);
        });
        document.getElementById('selectedTagsInput').value = JSON.stringify(selectedTagIds);
    }

    if (addTagBtn && newTagInput) {
        addTagBtn.addEventListener('click', async () => {
            const name = newTagInput.value.trim();
            if (!name) return;
            try {
                const res = await fetch(BASE + '/api/tags', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    credentials: 'include',
                    body: JSON.stringify({ name })
                });
                const result = await res.json();
                if (res.ok) {
                    const newTag = result.tag;
                    if (!allTags.find(t => t.id === newTag.id)) {
                        allTags.push(newTag);
                    }
                    if (!selectedTagIds.includes(newTag.id)) {
                        selectedTagIds.push(newTag.id);
                    }
                    newTagInput.value = '';
                    renderTags();
                } else {
                    alert('Erreur: ' + (result.error || result.message));
                }
            } catch (err) {
                console.error(err);
                alert('Network error while creating tag.');
            }
        });
    }

    // ── Fonctions du Modal ───────────────────────────────────────────────────
    function openPerkModal(slotIndex) {
        currentPerkSlotIndex = slotIndex;
        populateModalPerkGrid();
        perkModal.classList.add('active');
    }

    window.closePerkModal = function() {
        perkModal.classList.remove('active');
        currentPerkSlotIndex = null;
    };

    function selectPerkFromModal(perk) {
        if (currentPerkSlotIndex === null) return;
        
        selectedPerks[currentPerkSlotIndex] = {
            id: perk.id,
            name: perk.name,
            icon: perk.icon ? (perk.icon.startsWith('/frontend/') ? BASE + perk.icon : `${BASE}/frontend/assets/perks/${buildTypeSelect.value}/${perk.icon}`) : null
        };
        
        const slot = document.querySelector(`[data-type="perk"][data-index="${currentPerkSlotIndex}"]`);
        renderSlot(slot);
        closePerkModal();
    }

    function openItemModal() {
        populateModalItemGrid();
        itemModal.classList.add('active');
    }

    window.closeItemModal = function() {
        itemModal.classList.remove('active');
    };

    function selectItemFromModal(item) {
        selectedItem = {
            id: item.id,
            name: item.name,
            item_type_id: item.item_type_id,
            icon: item.icon ? (item.icon.startsWith('/frontend/') ? BASE + item.icon : `${BASE}/frontend/assets/items/${item.icon}`) : null
        };

        const slot = document.getElementById('itemSlot');
        renderSlot(slot);
        closeItemModal();

        // Réinitialiser les addons car l'item a changé
        selectedAddons = {};
        initializeAddonSlots();
    }

    function openAddonModal(slotIndex) {
        currentAddonSlotIndex = slotIndex;
        populateModalAddonGrid();
        addonModal.classList.add('active');
    }

    window.closeAddonModal = function() {
        addonModal.classList.remove('active');
        currentAddonSlotIndex = null;
    };

    function selectAddonFromModal(addon) {
        if (currentAddonSlotIndex === null) return;

        // Éviter de sélectionner deux fois le même addon
        const otherIndex = currentAddonSlotIndex === 0 ? 1 : 0;
        if (selectedAddons[otherIndex] && selectedAddons[otherIndex].id === addon.id) {
            alert('This addon is already selected.');
            return;
        }

        selectedAddons[currentAddonSlotIndex] = {
            id: addon.id,
            name: addon.name,
            icon: addon.icon ? (addon.icon.startsWith('/frontend/') ? BASE + addon.icon : `${BASE}/frontend/assets/addons/${buildTypeSelect.value}/${addon.icon}`) : null
        };

        const slot = document.querySelector(`[data-type="addon"][data-index="${currentAddonSlotIndex}"]`);
        renderSlot(slot);
        closeAddonModal();
    }

    // ── Drag & Drop handlers ─────────────────────────────────────────────────
    let draggedItem = null;

    function handleDragStart(e) {
        draggedItem = {
            id: e.currentTarget.dataset.id,
            type: e.currentTarget.dataset.type,
            name: e.currentTarget.querySelector('.name')?.textContent || 'Item',
            icon: e.currentTarget.querySelector('img')?.src || null
        };
        e.dataTransfer.effectAllowed = 'copy';
    }

    function setupDropZone(slot) {
        const slotType = slot.dataset.type;
        const slotIndex = parseInt(slot.dataset.index);

        // Au click, ouvrir la modale correspondante
        slot.addEventListener('click', (e) => {
            if (e.target.closest('.slot-remove')) return;
            e.preventDefault();
            if (slotType === 'perk') {
                openPerkModal(slotIndex);
            } else if (slotType === 'addon') {
                // Block addon selection until item (survivor) or character (killer) is chosen
                const role = buildTypeSelect.value;
                if (role === 'survivor' && !selectedItem) {
                    alert('Please select an item first before choosing addons.');
                    return;
                }
                if (role === 'killer' && !characterSelect.value) {
                    alert('Please select a character first before choosing addons.');
                    return;
                }
                openAddonModal(slotIndex);
            } else if (slotType === 'item') {
                openItemModal();
            } else if (slotType === 'offering') {
                openOfferingModal();
            }
        });

        // Drag over pour tous les slots
        slot.addEventListener('dragover', (e) => {
            e.preventDefault();
            e.dataTransfer.dropEffect = 'move';
            slot.classList.add('drag-over');
        });

        slot.addEventListener('dragleave', () => {
            slot.classList.remove('drag-over');
        });

        // Drop pour tous les slots
        slot.addEventListener('drop', (e) => {
            e.preventDefault();
            slot.classList.remove('drag-over');

            if (!draggedItem) return;

            // Les perks ne peuvent être déplacées que d'un slot à un autre (pas depuis la grille)
            if (draggedItem.type !== slotType) return;

            // Pour les perks: drag-drop entre slots uniquement
            if (slotType === 'perk' && draggedItem.fromSlot !== undefined) {
                const fromIndex = draggedItem.fromSlot;
                const toIndex = slotIndex;

                // Échanger les perks
                const temp = selectedPerks[toIndex];
                selectedPerks[toIndex] = selectedPerks[fromIndex];
                selectedPerks[fromIndex] = temp;

                // Rafraîchir les deux slots
                renderSlot(slot);
                const fromSlot = document.querySelector(`[data-type="perk"][data-index="${fromIndex}"]`);
                renderSlot(fromSlot);
                draggedItem = null;
                return;
            }

            // Pour les addons: même logique
            if (slotType === 'addon') {
                if (draggedItem.fromSlot !== undefined) {
                    const fromIndex = draggedItem.fromSlot;
                    const toIndex = slotIndex;

                    const temp = selectedAddons[toIndex];
                    selectedAddons[toIndex] = selectedAddons[fromIndex];
                    selectedAddons[fromIndex] = temp;

                    renderSlot(slot);
                    const fromSlot = document.querySelector(`[data-type="addon"][data-index="${fromIndex}"]`);
                    renderSlot(fromSlot);
                    draggedItem = null;
                    return;
                }

                if (Object.keys(selectedAddons).length < 2 || selectedAddons[slotIndex]) {
                    selectedAddons[slotIndex] = draggedItem;
                } else {
                    alert('Maximum 2 addons');
                    return;
                }
            }

            // Pour les items
            if (slotType === 'item') {
                selectedItem = draggedItem;
            }

            renderSlot(slot);
            draggedItem = null;
        });
    }

    function renderSlot(slot) {
        const slotType = slot.dataset.type;
        const slotIndex = parseInt(slot.dataset.index);
        let data = null;

        if (slotType === 'perk') {
            data = selectedPerks[slotIndex];
        } else if (slotType === 'addon') {
            data = selectedAddons[slotIndex];
        } else if (slotType === 'item') {
            data = selectedItem;
        } else if (slotType === 'offering') {
            data = selectedOffering;
        }

        if (data) {
            slot.className = 'slot filled';
            slot.dataset.id = data.id;
            slot.innerHTML = `
                ${data.icon ? `<img src="${data.icon}" alt="${data.name}" draggable="true">` : '<div style="color: #999;">No Icon</div>'}
                <button class="slot-remove" onclick="event.stopPropagation(); removeItem(event);">✕</button>
            `;

            // Ajouter drag-drop sur l'image pour les perks et addons
            if ((slotType === 'perk' || slotType === 'addon') && slot.querySelector('img')) {
                const img = slot.querySelector('img');
                img.addEventListener('dragstart', (e) => {
                    e.stopPropagation();
                    draggedItem = {
                        id: data.id,
                        type: slotType,
                        name: data.name,
                        icon: data.icon,
                        fromSlot: slotIndex
                    };
                    e.dataTransfer.effectAllowed = 'move';
                });
            }
        } else {
            slot.className = 'slot';
            if (slotType === 'perk') {
                slot.innerHTML = `<div class="slot-label">Perk ${slotIndex + 1}</div>`;
            } else if (slotType === 'addon') {
                slot.innerHTML = `<div class="slot-label">Addon ${slotIndex + 1}</div>`;
            } else if (slotType === 'item') {
                slot.innerHTML = `<div class="slot-label">Item</div>`;
            } else if (slotType === 'offering') {
                slot.innerHTML = `<div class="slot-label">Offering</div>`;
            }
        }

        if (slotType === 'perk') {
            analyzeSynergies();
        }
    }

    // ── Fonction de suppression ────────────────────────────────────────────
    window.removeItem = function(e) {
        const slot = e.target.closest('.slot');
        const slotType = slot.dataset.type;
        const slotIndex = parseInt(slot.dataset.index);

        if (slotType === 'perk') {
            delete selectedPerks[slotIndex];
        } else if (slotType === 'addon') {
            delete selectedAddons[slotIndex];
        } else if (slotType === 'item') {
            selectedItem = null;
        } else if (slotType === 'offering') {
            selectedOffering = null;
        }

        renderSlot(slot);
        if (slotType === 'perk') {
            analyzeSynergies();
        }
    };

    // ── Event listeners ────────────────────────────────────────────────────
    buildTypeSelect.addEventListener('change', () => {
        populateCharacters();

        const role = buildTypeSelect.value;
        if (role === 'survivor') {
            itemSelectorContainer.style.display = 'block';
        } else {
            itemSelectorContainer.style.display = 'none';
        }

        // Réinitialiser les sélections
        selectedPerks = {};
        selectedAddons = {};
        selectedItem = null;
        selectedOffering = null;
        initializePerkSlots();
        initializeAddonSlots();
        if (itemSlot) renderSlot(itemSlot);
        if (offeringSlot) renderSlot(offeringSlot);
    });

    characterSelect.addEventListener('change', () => {
        selectedAddons = {};
        initializeAddonSlots();
    });

    modalPerkSearch.addEventListener('input', populateModalPerkGrid);
    modalItemSearch.addEventListener('input', populateModalItemGrid);
    modalAddonSearch.addEventListener('input', populateModalAddonGrid);
    modalOfferingSearch.addEventListener('input', populateModalOfferingGrid);

    // ── Initialisation ────────────────────────────────────────────────────
    initializePerkSlots();
    initializeAddonSlots();
    if (itemSlot) setupDropZone(itemSlot); // Activer le click et drop sur le slot d'item
    if (offeringSlot) setupDropZone(offeringSlot); // Activer le click sur le slot d'offrande
    populateCharacters();
    populateTeams();
    renderTags();
    
    const visibilitySelect = document.getElementById('visibilitySelect');
    const teamSelectGroup = document.getElementById('teamSelectGroup');
    if (visibilitySelect && teamSelectGroup) {
        visibilitySelect.addEventListener('change', (e) => {
            if (e.target.value === 'team') {
                teamSelectGroup.style.display = 'block';
            } else {
                teamSelectGroup.style.display = 'none';
            }
        });
    }
    
    const role = buildTypeSelect.value;
    if (role === 'survivor') {
        itemSelectorContainer.style.display = 'block';
    } else {
        itemSelectorContainer.style.display = 'none';
    }

    // ── Pre-fill Build Data ───────────────────────────────────────────────
    if (typeof EDIT_BUILD_ID !== 'undefined' && EDIT_BUILD_ID > 0) {
        try {
            const buildRes = await fetch(BASE + '/api/build/' + EDIT_BUILD_ID);
            if (buildRes.ok) {
                const bData = await buildRes.json();
                const build = bData.build;
                
                // Set form fields
                document.querySelector('[name="title"]').value = build.title;
                document.querySelector('[name="description"]').value = build.description || '';
                
                if (build.build_type) {
                    buildTypeSelect.value = build.build_type;
                    buildTypeSelect.dispatchEvent(new Event('change'));
                }
                
                if (build.character_id) {
                    characterSelect.value = build.character_id;
                    characterSelect.dispatchEvent(new Event('change'));
                }
                
                if (build.visibility) {
                    visibilitySelect.value = build.visibility;
                    visibilitySelect.dispatchEvent(new Event('change'));
                }
                
                if (build.team_id && visibilitySelect.value === 'team') {
                    document.querySelector('[name="teamId"]').value = build.team_id;
                }
                
                // Set Tags
                if (build.tags) {
                    build.tags.forEach(t => {
                        selectedTagIds.push(t.id);
                    });
                    renderTags();
                }
                
                // Set Perks
                if (build.perks) {
                    build.perks.forEach((p, index) => {
                        if (index < 4) {
                            selectedPerks[index] = {
                                ...p,
                                icon: p.icon ? (p.icon.startsWith('/frontend/') ? BASE + p.icon : `${BASE}/frontend/assets/perks/${build.build_type}/${p.icon}`) : null
                            };
                            renderSlot(document.querySelector(`.slot[data-type="perk"][data-index="${index}"]`));
                        }
                    });
                    analyzeSynergies();
                }
                
                // Set Addons
                if (build.addons) {
                    build.addons.forEach((a, index) => {
                        if (index < 2) {
                            selectedAddons[index] = {
                                ...a,
                                icon: a.icon ? (a.icon.startsWith('/frontend/') ? BASE + a.icon : `${BASE}/frontend/assets/addons/${a.icon}`) : null
                            };
                            renderSlot(document.querySelector(`.slot[data-type="addon"][data-index="${index}"]`));
                        }
                    });
                }
                
                // Set Item
                if (build.item) {
                    selectedItem = {
                        ...build.item,
                        icon: build.item.icon ? (build.item.icon.startsWith('/frontend/') ? BASE + build.item.icon : `${BASE}/frontend/assets/items/${build.item.icon}`) : null
                    };
                    renderSlot(itemSlot);
                }
                
                // Set Offering
                if (build.offering) {
                    selectedOffering = {
                        ...build.offering,
                        icon: build.offering.icon ? (build.offering.icon.startsWith('/frontend/') ? BASE + build.offering.icon : `${BASE}/frontend/assets/offerings/${build.offering.icon}`) : null
                    };
                    renderSlot(offeringSlot);
                }
            }
        } catch (e) {
            console.error('Error fetching build:', e);
        }
    }

    // ── Form submission ───────────────────────────────────────────────────
    document.getElementById('buildForm').addEventListener('submit', async (e) => {
        e.preventDefault();
        const formData = new FormData(e.target);

        const perkIds = Object.values(selectedPerks).map(p => parseInt(p.id));
        const addonIds = Object.values(selectedAddons).map(a => parseInt(a.id));
        const itemId = selectedItem ? parseInt(selectedItem.id) : null;

        if (perkIds.length === 0) {
            alert('Please select at least 1 perk.');
            return;
        }

        const data = {
            title:       formData.get('title'),
            build_type:  formData.get('build_type'),
            description: formData.get('description'),
            visibility:  formData.get('visibility'),
            teamId:      formData.get('visibility') === 'team' ? parseInt(formData.get('teamId')) || null : null,
            characterId: parseInt(formData.get('characterId')) || null,
            itemId:      itemId,
            offeringId:  selectedOffering ? parseInt(selectedOffering.id) : null,
            perkIds:     perkIds,
            addonIds:    addonIds,
            tagIds:      selectedTagIds,
        };

        const isEditing = typeof EDIT_BUILD_ID !== 'undefined' && EDIT_BUILD_ID > 0;
        const endpoint = isEditing ? '/api/build/' + EDIT_BUILD_ID : '/api/build/create';
        const method = isEditing ? 'PUT' : 'POST';

        try {
            const res = await fetch(BASE + endpoint, {
                method: method,
                headers: { 'Content-Type': 'application/json' },
                credentials: 'include',
                body: JSON.stringify(data),
            });
            const result = await res.json();
            if (res.ok) {
                alert(isEditing ? '✅ Build updated successfully!' : '✅ Build created successfully!');
                window.location.href = BASE + '/my-builds';
            } else {
                alert('❌ Erreur : ' + (result.error || 'Inconnue'));
            }
        } catch (err) {
            console.error(err);
            alert('Network error.');
        }
    });
});
