document.addEventListener('DOMContentLoaded', () => {
    const btn = document.getElementById('importDefaultDataBtn');
    if (btn) {
        btn.addEventListener('click', async () => {
            const statusElement = document.getElementById('importStatus');
            statusElement.textContent = 'Import in progress...';
            statusElement.className = 'mt-2 text-sm text-blue-600';

            try {
                const basePath = window.location.pathname.split('/BeyondFog')[0] + '/BeyondFog';
                const response = await fetch(basePath + '/api/admin/import-default-data', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    credentials: 'include'
                });

                const result = await response.json();
                if (response.ok) {
                    statusElement.textContent = result.summary;
                    statusElement.className = 'mt-2 text-sm text-green-600';
                    alert('✅ Import completed successfully!');
                } else {
                    statusElement.textContent = 'Error: ' + (result.error || 'Unknown');
                    statusElement.className = 'mt-2 text-sm text-red-600';
                    alert('❌ Error during import: ' + (result.error || 'Unknown'));
                }
            } catch (error) {
                statusElement.textContent = 'Network error: ' + error.message;
                statusElement.className = 'mt-2 text-sm text-red-600';
                console.error('Error:', error);
                alert('❌ Network error. Check the console.');
            }
        });
    }
});
