#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel

function count_files {
  find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

total=$(count_files)
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
  read -r -p "Ta réponse : " guess
  if [[ ! $guess =~ ^[0-9]+$ ]]
  then
    echo "Entre un nombre entier positif."
  elif (( 10#$guess < total ))
  then
    echo "Trop bas, essaie encore."
  elif (( 10#$guess > total ))
  then
    echo "Trop haut, essaie encore."
  else
    echo "Bravo, tu as trouvé !"
    break
  fi
done