document.addEventListener('DOMContentLoaded', () => {
    const basePath = window.location.pathname.split('/BeyondFog')[0] + '/BeyondFog';

    const form = document.getElementById('createItemForm');
    if (form) {
        form.addEventListener('submit', async (e) => {
            e.preventDefault();
            const formData = new FormData(form);

            try {
                const response = await fetch(basePath + '/api/admin/items/create', {
                    method: 'POST',
                    body: formData,
                    credentials: 'include'
                });

                const result = await response.json();
                if (response.ok) {
                    alert('Item created successfully!');
                    window.location.href = basePath + '/admin';
                } else {
                    alert(`Error: ${result.error || 'Unknown error'}`);
                }
            } catch (error) {
                console.error('Error:', error);
                alert('An error occurred. Check the console.');
            }
        });
    }
});
