# Sample Duplicate Finder (PowerShell)

Utilitaire léger en **PowerShell** permettant de détecter rapidement les fichiers en double dans des bibliothèques de samples audio et d'instruments (ex. répertoires multi-formats comme *Ableton*, *Kontakt*, *EXS24* ou *NNXT*), tout en préservant les variations légitimes.

---

## 🎯 Objectif et logique de détection

Contrairement aux détecteurs génériques, ce script est pensé pour l'organisation de banques de sons MAO :

* **Doublon confirmé :** deux fichiers (ou plus) ayant **strictement le même nom complet** (`Name`) **et** la **même taille exacte en octets** (`Length`).
* **Séries préservées :** les séquences de samples nommées `xxx (1)`, `xxx (2)`, etc. ne sont pas considérées comme des doublons, car leurs noms sont distincts.
* **Homonymes ignorés :** deux fichiers portant le même nom (ex. `Kick_01.wav`) mais ayant une taille différente sont traités comme des fichiers distincts.

---

## ✨ Fonctionnalités

* **Analyse récursive** complète d'un dossier et de tous ses sous-répertoires.
* **Sélection graphique du dossier cible** via une boîte de dialogue Windows standard (`FolderBrowserDialog`).
* **Exécution simplifiée en un double-clic** grâce à un lanceur `.bat` contournant les restrictions locales d'exécution PowerShell sans modifier la configuration globale du système.
* **Rapport clair en console** affichant chaque groupe de doublons confirmés, sa taille en octets et le chemin complet de chaque occurrence.

---

## 📂 Structure des fichiers

```text
├── Tri_Doublons.ps1          # Script principal d'analyse PowerShell
├── Lancer_Tri_Doublons.bat   # Lanceur double-clic (ExecutionPolicy Bypass)
└── README.md                 # Documentation du projet
