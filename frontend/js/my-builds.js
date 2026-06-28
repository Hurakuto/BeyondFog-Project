if (typeof window.basePath === 'undefined') {
    const pathParts = window.location.pathname.split('/');
    const beyondFogIndex = pathParts.indexOf('BeyondFog');
    window.basePath = beyondFogIndex !== -1
        ? '/' + pathParts.slice(1, beyondFogIndex + 1).join('/')
        : '';
}

async function deleteBuild(buildId) {
    if (!confirm('Êtes-vous sûr de vouloir supprimer ce build ?')) {
        return;
    }

    try {
        const response = await fetch(window.basePath + '/api/build/' + buildId, {
            method: 'DELETE',
            credentials: 'include'
        });

        if (response.ok) {
            alert('Build supprimé avec succès');
            window.location.reload();
        } else {
            const result = await response.json();
            alert('Erreur: ' + (result.error || 'Impossible de supprimer le build'));
        }
    } catch (error) {
        console.error('Erreur:', error);
        alert('Erreur réseau');
    }
}
