document.addEventListener('DOMContentLoaded', () => {
    const basePath = window.location.pathname.split('/BeyondFog')[0] + '/BeyondFog';

    const roleSelect = document.getElementById('role-select');
    const charContainer = document.getElementById('character-container');
    const charSelect = document.getElementById('character-select');
    const itemContainer = document.getElementById('item-container');
    const itemSelect = document.getElementById('item-select');

    if (roleSelect) {
        roleSelect.addEventListener('change', (e) => {
            const role = e.target.value;
            if (role === 'survivor') {
                charContainer.style.display = 'none';
                charSelect.required = false;
                charSelect.value = '';

                itemContainer.style.display = 'block';
                itemSelect.required = true;
            } else if (role === 'killer') {
                charContainer.style.display = 'block';
                charSelect.required = true;

                itemContainer.style.display = 'none';
                itemSelect.required = false;
                itemSelect.value = '';
            } else {
                charContainer.style.display = 'none';
                charSelect.required = false;
                itemContainer.style.display = 'none';
                itemSelect.required = false;
            }
        });
    }

    const form = document.getElementById('createAddonForm');
    if (form) {
        form.addEventListener('submit', async (e) => {
            e.preventDefault();
            const formData = new FormData(form);

            try {
                const response = await fetch(basePath + '/api/admin/addons/create', {
                    method: 'POST',
                    body: formData,
                    credentials: 'include'
                });

                const result = await response.json();
                if (response.ok) {
                    alert('✅ Addon created successfully!');
                    window.location.href = basePath + '/admin';
                } else {
                    alert(`Error: ${result.error || 'Unknown error'}`);
                }
            } catch (error) {
                console.error('Error:', error);
                alert('An error occurred.');
            }
        });
    }
});
