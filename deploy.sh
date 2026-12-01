#!/bin/sh
# Publie la derniere version de l'application.
#
# CE SCRIPT A ETE REPARE LE 15 OCTOBRE. Il copiait « ../FORM Paris/FORM_APP.html »,
# un chemin qui supposait que ce dossier etait a COTE de « FORM Paris ». Le dossier
# a ete deplace DEDANS : la copie echouait donc, et « deploy.sh » publiait
# silencieusement l'ancien index.html — ou rien du tout.
#
# Le fichier de travail est desormais FORM_APP.html, dans ce dossier. Le garde-fou
# d'origine (ne jamais publier le plan d'affaires) tient toujours, mais il repose
# maintenant sur le .gitignore, qui exclut xlsx, pdf, docx, key et numbers.
set -e
cd "$(dirname "$0")"
cp FORM_APP.html index.html
git add index.html photos
git commit -m "${1:-Mise a jour du prototype}" || { echo "Rien de nouveau a publier."; exit 0; }
git push
echo "Publie. Comptez une a deux minutes avant que la page en ligne change."
