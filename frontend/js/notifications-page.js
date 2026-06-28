document.addEventListener('DOMContentLoaded', async function () {
    const notificationsList = document.getElementById('notificationsList');
    const emptyState = document.getElementById('emptyState');
    const markAllReadBtn = document.getElementById('markAllReadBtn');
    
    // Function to fetch notifications
    async function fetchNotifications() {
        try {
            const response = await fetch(window.basePath + '/api/notifications');
            if (!response.ok) throw new Error('Failed to fetch');
            
            const data = await response.json();
            renderNotifications(data.notifications || []);
            
            if (data.unread_count > 0) {
                markAllReadBtn.classList.remove('hidden');
            } else {
                markAllReadBtn.classList.add('hidden');
            }
        } catch (error) {
            console.error('Error fetching notifications:', error);
            notificationsList.innerHTML = '<div class="p-6 text-red-400">Failed to load notifications.</div>';
        }
    }

    function renderNotifications(notifications) {
        if (notifications.length === 0) {
            notificationsList.classList.add('hidden');
            emptyState.classList.remove('hidden');
            emptyState.classList.add('flex');
            return;
        }

        notificationsList.classList.remove('hidden');
        emptyState.classList.add('hidden');
        emptyState.classList.remove('flex');

        notificationsList.innerHTML = notifications.map(notif => {
            let iconClass = 'fa-info-circle text-blue-400 bg-blue-900/30';
            if (notif.type === 'like') iconClass = 'fa-heart text-red-400 bg-red-900/30';
            else if (notif.type === 'comment') iconClass = 'fa-comment text-green-400 bg-green-900/30';
            else if (notif.type === 'team') iconClass = 'fa-users text-purple-400 bg-purple-900/30';

            const isRead = notif.is_read;
            const bgClass = isRead ? 'bg-transparent' : 'bg-gray-700/20';
            const borderLeft = isRead ? '' : 'border-l-4 border-l-blue-500';

            // Generate link if data contains link
            let wrapperTag = 'div';
            let href = '';
            if (notif.data && notif.data.link) {
                wrapperTag = 'a';
                href = `href="${window.basePath}${notif.data.link}"`;
            }

            return `
                <${wrapperTag} ${href} class="block p-6 ${bgClass} ${borderLeft} hover:bg-gray-700/40 transition-colors cursor-pointer group" data-id="${notif.id}">
                    <div class="flex gap-4">
                        <div class="w-10 h-10 rounded-full flex items-center justify-center shrink-0 ${iconClass}">
                            <i class="fas"></i>
                        </div>
                        <div class="flex-1">
                            <h4 class="text-white font-semibold text-sm">${notif.title}</h4>
                            <p class="text-gray-400 text-sm mt-1">${notif.message}</p>
                            <span class="text-gray-500 text-xs block mt-2">${new Date(notif.created_at).toLocaleString()}</span>
                        </div>
                        ${!isRead ? `
                        <button class="mark-read-btn opacity-0 group-hover:opacity-100 text-blue-400 hover:text-blue-300 text-sm font-medium transition-opacity" data-id="${notif.id}">
                            Mark as read
                        </button>
                        ` : ''}
                    </div>
                </${wrapperTag}>
            `;
        }).join('');

        // Attach mark read listeners
        document.querySelectorAll('.mark-read-btn').forEach(btn => {
            btn.addEventListener('click', async (e) => {
                e.preventDefault(); // Prevent link click
                e.stopPropagation();
                await markAsRead(e.target.dataset.id);
            });
        });
    }

    async function markAsRead(id) {
        try {
            await fetch(window.basePath + `/api/notifications/${id}/read`, { method: 'PUT' });
            fetchNotifications(); // Refresh list
        } catch (error) {
            console.error('Error marking as read:', error);
        }
    }

    if (markAllReadBtn) {
        markAllReadBtn.addEventListener('click', async () => {
            try {
                await fetch(window.basePath + '/api/notifications/read-all', { method: 'PUT' });
                fetchNotifications(); // Refresh list
            } catch (error) {
                console.error('Error marking all as read:', error);
            }
        });
    }

    // Initial fetch
    fetchNotifications();
});
