# Script d'installation automatique du module Open Academy dans Odoo
# Usage: .\install_module.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  INSTALLATION DU MODULE OPEN ACADEMY" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Chemins possibles d'Odoo
$possiblePaths = @(
    "C:\odoo\addons",
    "C:\Program Files\Odoo\addons",
    "C:\Program Files (x86)\Odoo\addons",
    "$env:USERPROFILE\odoo\addons",
    "C:\Odoo\addons"
)

$odooAddonsPath = $null
$currentPath = $PSScriptRoot

# Chercher le répertoire addons d'Odoo
Write-Host "🔍 Recherche du répertoire Odoo..." -ForegroundColor Yellow
foreach ($path in $possiblePaths) {
    if (Test-Path $path) {
        $odooAddonsPath = $path
        Write-Host "✓ Répertoire Odoo trouvé: $path" -ForegroundColor Green
        break
    }
}

# Si non trouvé, demander à l'utilisateur
if (-not $odooAddonsPath) {
    Write-Host "⚠ Répertoire Odoo non trouvé automatiquement." -ForegroundColor Yellow
    Write-Host ""
    $customPath = Read-Host "Entrez le chemin vers le répertoire 'addons' d'Odoo (ex: C:\odoo\addons)"
    
    if (Test-Path $customPath) {
        $odooAddonsPath = $customPath
    } else {
        Write-Host "❌ Chemin invalide. Installation annulée." -ForegroundColor Red
        exit 1
    }
}

# Chemin de destination
$destinationPath = Join-Path $odooAddonsPath "openacademy"

Write-Host ""
Write-Host "📦 Installation du module..." -ForegroundColor Yellow
Write-Host "   Source: $currentPath" -ForegroundColor Gray
Write-Host "   Destination: $destinationPath" -ForegroundColor Gray
Write-Host ""

# Vérifier si le module existe déjà
if (Test-Path $destinationPath) {
    Write-Host "⚠ Le module existe déjà à: $destinationPath" -ForegroundColor Yellow
    $overwrite = Read-Host "Voulez-vous le remplacer? (O/N)"
    
    if ($overwrite -eq "O" -or $overwrite -eq "o") {
        Write-Host "🗑️  Suppression de l'ancienne version..." -ForegroundColor Yellow
        Remove-Item -Path $destinationPath -Recurse -Force
    } else {
        Write-Host "❌ Installation annulée." -ForegroundColor Red
        exit 1
    }
}

# Copier le module
try {
    Write-Host "📋 Copie des fichiers..." -ForegroundColor Yellow
    Copy-Item -Path $currentPath -Destination $destinationPath -Recurse -Force
    
    # Vérifier que le fichier __manifest__.py existe
    $manifestPath = Join-Path $destinationPath "__manifest__.py"
    if (Test-Path $manifestPath) {
        Write-Host "✓ Module copié avec succès!" -ForegroundColor Green
    } else {
        Write-Host "⚠ Attention: __manifest__.py non trouvé!" -ForegroundColor Yellow
    }
    
} catch {
    Write-Host "❌ Erreur lors de la copie: $_" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  INSTALLATION TERMINÉE!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Prochaines étapes:" -ForegroundColor Cyan
Write-Host "   1. Redémarrez le serveur Odoo" -ForegroundColor White
Write-Host "   2. Connectez-vous à Odoo en tant qu'administrateur" -ForegroundColor White
Write-Host "   3. Allez dans: Applications → Mettre à jour la liste" -ForegroundColor White
Write-Host "   4. Recherchez 'Open Academy' et installez-le" -ForegroundColor White
Write-Host ""
Write-Host "📍 Module installé à: $destinationPath" -ForegroundColor Gray
Write-Host ""

