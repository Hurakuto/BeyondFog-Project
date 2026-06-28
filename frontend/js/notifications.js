document.addEventListener('DOMContentLoaded', async function () {
    if (typeof window.basePath === 'undefined') {
        const pathParts = window.location.pathname.split('/');
        const beyondFogIndex = pathParts.indexOf('BeyondFog');
        window.basePath = beyondFogIndex !== -1
            ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
            : '';
    }
    const BASE = window.basePath;

    const notificationContainer = document.getElementById('notificationContainer');
    const notificationBtn = document.getElementById('notificationBtn');
    const notificationBadge = document.getElementById('notificationBadge');
    const notificationDropdown = document.getElementById('notificationDropdown');
    const invitationsList = document.getElementById('invitationsList');

    // Create toast container
    let toastContainer = document.getElementById('toast-container');
    if (!toastContainer) {
        toastContainer = document.createElement('div');
        toastContainer.id = 'toast-container';
        toastContainer.className = 'fixed bottom-5 right-5 z-[9999] flex flex-col gap-2';
        document.body.appendChild(toastContainer);
    }

    function showToast(message, type = 'info') {
        const toast = document.createElement('div');
        
        // Define colors based on type
        let bgClass, borderClass, iconClass, icon;
        switch(type) {
            case 'success':
                bgClass = 'bg-green-900/80';
                borderClass = 'border-green-500/50';
                iconClass = 'text-green-400';
                icon = 'fa-check-circle';
                break;
            case 'error':
            case 'danger':
                bgClass = 'bg-red-900/80';
                borderClass = 'border-red-500/50';
                iconClass = 'text-red-400';
                icon = 'fa-exclamation-circle';
                break;
            default:
                bgClass = 'bg-blue-900/80';
                borderClass = 'border-blue-500/50';
                iconClass = 'text-blue-400';
                icon = 'fa-info-circle';
        }

        toast.className = `${bgClass} border ${borderClass} text-white px-4 py-3 rounded-lg shadow-lg flex items-center gap-3 backdrop-blur-md transform transition-all duration-300 translate-y-10 opacity-0`;
        
        toast.innerHTML = `
            <i class="fas ${icon} ${iconClass} text-xl"></i>
            <div class="text-sm font-medium">${message}</div>
            <button class="ml-auto text-gray-400 hover:text-white transition-colors">
                <i class="fas fa-times"></i>
            </button>
        `;

        toastContainer.appendChild(toast);

        // Animate in
        setTimeout(() => {
            toast.classList.remove('translate-y-10', 'opacity-0');
        }, 10);

        // Close button logic
        const closeBtn = toast.querySelector('button');
        closeBtn.addEventListener('click', () => {
            toast.classList.add('opacity-0', 'translate-x-10');
            setTimeout(() => toast.remove(), 300);
        });

        // Auto remove after 5s
        setTimeout(() => {
            if (toast.parentNode) {
                toast.classList.add('opacity-0', 'translate-x-10');
                setTimeout(() => toast.remove(), 300);
            }
        }, 5000);
    }

    // Modal elements
    const verifyInviteModal = document.getElementById('verifyInviteModal');
    const inviteVerificationCode = document.getElementById('inviteVerificationCode');
    const submitVerifyBtn = document.getElementById('submitVerifyBtn');
    const cancelVerifyBtn = document.getElementById('cancelVerifyBtn');

    let currentInviteId = null;

    // Fetch invitations
    async function fetchInvitations() {
        try {
            const res = await fetch(BASE + '/api/user/invitations', { credentials: 'include' });
            if (!res.ok) return;

            const data = await res.json();
            let totalUnread = 0;
            if (data.invitations) {
                totalUnread += data.invitations.length;
                renderInvitations(data.invitations);
            }
            return totalUnread;
        } catch (e) {
            console.error('Erreur lors du chargement des invitations:', e);
            return 0;
        }
    }

    async function fetchUnreadNotificationsCount() {
        try {
            const res = await fetch(BASE + '/api/notifications/unread-count', { credentials: 'include' });
            if (!res.ok) return 0;
            const data = await res.json();
            return data.unread_count || 0;
        } catch (e) {
            console.error('Erreur notifications unread:', e);
            return 0;
        }
    }

    async function updateGlobalBadge() {
        if (!notificationBadge) return;
        
        const invCount = await fetchInvitations();
        const notifCount = await fetchUnreadNotificationsCount();
        const total = invCount + notifCount;

        if (total > 0) {
            notificationBadge.style.display = 'inline-flex';
            notificationBadge.textContent = total;
            const mobileBadge = document.getElementById('notificationBadgeMobile');
            if (mobileBadge) {
                mobileBadge.style.display = 'inline-flex';
                mobileBadge.textContent = total;
            }
        } else {
            notificationBadge.style.display = 'none';
            const mobileBadge = document.getElementById('notificationBadgeMobile');
            if (mobileBadge) mobileBadge.style.display = 'none';
        }
    }

    function renderInvitations(invitations) {
        if (!notificationContainer) return;

        if (invitations.length > 0) {
            if (notificationContainer) notificationContainer.style.display = 'block';
            
            invitationsList.innerHTML = invitations.map(inv => `
                <div style="padding: 10px; border-bottom: 1px solid #334155;">
                    <div style="color: #e2e8f0; font-size: 13px; margin-bottom: 5px;">
                        <strong>${inv.sender_name}</strong> vous a invité à rejoindre <strong>${inv.team_name}</strong>.
                    </div>
                    <div style="display: flex; gap: 5px;">
                        <button class="accept-btn" data-id="${inv.id}" style="background: #22c55e; color: white; border: none; padding: 4px 8px; border-radius: 4px; cursor: pointer; font-size: 12px; flex: 1;">Accepter</button>
                        <button class="decline-btn" data-id="${inv.id}" style="background: #ef4444; color: white; border: none; padding: 4px 8px; border-radius: 4px; cursor: pointer; font-size: 12px; flex: 1;">Refuser</button>
                    </div>
                </div>
            `).join('');

            // Attach events
            document.querySelectorAll('.accept-btn').forEach(btn => {
                btn.addEventListener('click', (e) => requestAccept(e.target.dataset.id));
            });
            document.querySelectorAll('.decline-btn').forEach(btn => {
                btn.addEventListener('click', (e) => declineInvite(e.target.dataset.id));
            });
        } else {
            if (invitationsList) invitationsList.innerHTML = '<div style="color: #94a3b8; font-size: 13px; text-align: center; padding: 10px;">Aucune invitation</div>';
        }
    }

    // Toggle dropdown
    if (notificationBtn) {
        notificationBtn.addEventListener('click', (e) => {
            e.preventDefault();
            const isVisible = notificationDropdown.style.display === 'block';
            notificationDropdown.style.display = isVisible ? 'none' : 'block';
        });

        // Close when clicking outside
        document.addEventListener('click', (e) => {
            if (!notificationContainer.contains(e.target)) {
                notificationDropdown.style.display = 'none';
            }
        });
    }

    // Accept Invite (Request code)
    async function requestAccept(inviteId) {
        try {
            const res = await fetch(BASE + '/api/invitation/request-accept', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ invitation_id: inviteId })
            });
            const result = await res.json();
            
            if (res.ok) {
                currentInviteId = inviteId;
                notificationDropdown.style.display = 'none';
                verifyInviteModal.style.display = 'flex';
            } else {
                showToast('Erreur: ' + (result.error || 'Impossible de demander le code.'), 'error');
            }
        } catch (e) {
            showToast('Erreur réseau.', 'error');
        }
    }

    // Submit Verification Code
    if (submitVerifyBtn) {
        submitVerifyBtn.addEventListener('click', async () => {
            const code = inviteVerificationCode.value.trim();
            if (!code || code.length !== 6) {
                showToast('Veuillez entrer un code à 6 chiffres.', 'error');
                return;
            }

            try {
                const res = await fetch(BASE + '/api/invitation/accept', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ invitation_id: currentInviteId, code: code })
                });
                const result = await res.json();
                
                if (res.ok) {
                    showToast('Bienvenue dans l\'équipe !', 'success');
                    verifyInviteModal.style.display = 'none';
                    fetchInvitations(); // Refresh list
                } else {
                    showToast('Erreur: ' + (result.error || 'Code incorrect.'), 'error');
                }
            } catch (e) {
                showToast('Erreur réseau.', 'error');
            }
        });
    }

    if (cancelVerifyBtn) {
        cancelVerifyBtn.addEventListener('click', () => {
            verifyInviteModal.style.display = 'none';
            currentInviteId = null;
        });
    }

    // Decline Invite
    async function declineInvite(inviteId) {
        if (!confirm('Voulez-vous vraiment refuser cette invitation ?')) return;
        
        try {
            const res = await fetch(BASE + '/api/invitation/decline', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ invitation_id: inviteId })
            });
            
            if (res.ok) {
                fetchInvitations(); // Refresh list
                showToast('Invitation refusée.', 'info');
            } else {
                const result = await res.json();
                showToast('Erreur: ' + (result.error || 'Impossible de refuser.'), 'error');
            }
        } catch (e) {
            showToast('Erreur réseau.', 'error');
        }
    }

    // Init
    // Only fetch if user is likely logged in (e.g. check for logout button)
    const logBtn = document.getElementById('logBtn');
    if (logBtn && logBtn.textContent.trim().toLowerCase() === 'logout') {
        if (notificationContainer) notificationContainer.style.display = 'block';
        updateGlobalBadge();
        setInterval(updateGlobalBadge, 30000); // 30s polling
    }
});
