#!/bin/bash

clear

# ASCII géant
read -r -d '' TEXT << 'EOF'
███████╗████████╗██╗   ██╗██╗  ██╗███╗   ██╗███████╗████████╗
██╔════╝╚══██╔══╝██║   ██║██║ ██╔╝████╗  ██║██╔════╝╚══██╔══╝
███████╗   ██║   ██║   ██║█████╔╝ ██╔██╗ ██║█████╗     ██║   
╚════██║   ██║   ██║   ██║██╔═██╗ ██║╚██╗██║██╔══╝     ██║   
███████║   ██║   ╚██████╔╝██║  ██╗██║ ╚████║███████╗   ██║   
╚══════╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝   ╚═╝   
EOF

# Couleur rouge
RED='\e[31;1m'
NC='\e[0m'

# Calcul du centrage
rows=$(tput lines)
cols=$(tput cols)

# Compte le nombre de lignes du texte
line_count=$(echo "$TEXT" | wc -l)

# Position verticale
start_row=$(( (rows - line_count) / 2 ))

# Affichage centré
row=$start_row
while IFS= read -r line; do
    line_length=${#line}
    col=$(( (cols - line_length) / 2 ))
    tput cup "$row" "$col"
    echo -e "${RED}${line}${NC}"
    row=$((row + 1))
done <<< "$TEXT"

# Attend une touche
read -p ""
