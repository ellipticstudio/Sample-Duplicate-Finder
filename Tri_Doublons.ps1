Add-Type -AssemblyName System.Windows.Forms

$FolderBrowser = New-Object System.Windows.Forms.FolderBrowserDialog
$FolderBrowser.Description = "Sélectionne le dossier de samples à analyser"

if ($FolderBrowser.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
    $TargetPath = $FolderBrowser.SelectedPath
    Write-Host "Recherche des doublons (même nom + même taille) dans : $TargetPath`n" -ForegroundColor Cyan

    $ConfirmedCount = 0

    # 1. Regroupe par nom strictement identique (les séries (1), (2) ont des noms distincts)
    $SameNameGroups = Get-ChildItem -Path $TargetPath -Recurse -File |
        Group-Object -Property Name |
        Where-Object { $_.Count -gt 1 }

    foreach ($nameGroup in $SameNameGroups) {
        # 2. Garde uniquement les sous-groupes de même taille exacte (Length) avec au moins 2 fichiers
        $DuplicateSizeGroups = $nameGroup.Group |
            Group-Object -Property Length |
            Where-Object { $_.Count -gt 1 }

        foreach ($sg in $DuplicateSizeGroups) {
            $ConfirmedCount++
            Write-Host "[DOUBLON] $($nameGroup.Name) — Taille : $($sg.Name) octets" -ForegroundColor Yellow
            $sg.Group |
                Select-Object @{Name="Taille (octets)";Expression={$_.Length}}, FullName |
                Format-Table -AutoSize
        }
    }

    if ($ConfirmedCount -eq 0) {
        Write-Host "Aucun doublon détecté." -ForegroundColor Green
    } else {
        Write-Host "Total : $ConfirmedCount groupe(s) de doublons confirmés." -ForegroundColor Cyan
    }
} else {
    Write-Host "Opération annulée." -ForegroundColor DarkGray
}

Read-Host "`nAppuie sur Entrée pour fermer"