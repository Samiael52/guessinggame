all: README.md

README.md: guessinggame.sh
	echo "# Jeu de devinette" > README.md
	echo "" >> README.md
	echo "Date et heure de make : $$(date)" >> README.md
	echo "" >> README.md
	echo "Nombre de lignes de guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md