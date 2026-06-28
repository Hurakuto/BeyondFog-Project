document.addEventListener('DOMContentLoaded', () => {
    const basePath = window.location.pathname.split('/BeyondFog')[0] + '/BeyondFog';

    const form = document.getElementById('createOfferingForm');
    if (form) {
        form.addEventListener('submit', async (e) => {
            e.preventDefault();
            const formData = new FormData(form);

            try {
                const response = await fetch(basePath + '/api/admin/offerings/create', {
                    method: 'POST',
                    body: formData,
                    credentials: 'include'
                });

                const result = await response.json();
                if (response.ok) {
                    alert('✅ Offering created successfully!');
                    window.location.href = basePath + '/admin';
                } else {
                    alert(`❌ Error: ${result.error || 'Unknown error'}`);
                }
            } catch (error) {
                console.error('Error:', error);
                alert('⚠️ An error occurred.');
            }
        });
    }
});
