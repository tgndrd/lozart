#!/bin/bash
OLDIFS="$IFS"
IFS='|'

input="reduced.csv"
[ ! -f $input ] && { echo "$input file not found"; exit 99; }

cookie=""

destination_folder="Fichiers téléversés"
mkdir "$destination_folder"

while read form_id last_name company justif_pro assu_pro photo_prod_1 photo_prod_2 photo_prod_3 photo_prod_4 photo_stand
do
	name="$form_id $last_name $company"
	echo "Recupération des documents de: $name"

	echo "Creation de son dossier"
	subfolder="$destination_folder/$name"
	mkdir "$subfolder"

	if [[ "$justif_pro" ]]; then
		echo "Recuperation justificatif pro..."
        curl -s --output "$subfolder/attestion_professionel.pdf" --cookie "$cookie" $justif_pro
	else
		echo "Pas de justificatif pro."

	fi


    if [[ "$assu_pro" ]]; then
        echo "Recuperation assurance pro..."
        curl -s --output "$subfolder/assurance_professionel.pdf" --cookie "$cookie" $assu_pro
    else
        echo "Pas de assurance pro"
    fi
	if [[ "$photo_prod_1" ]]; then
	    echo "Recuperation photo de production une..."
        curl -s --output "$subfolder/photo_prod_1.jpg" --cookie "$cookie" $photo_prod_1
    else
	    echo "Pas de photo de production une"
    fi
	if [[ "$photo_prod_2" ]]; then
	    echo "Recuperation photo de production deux..."
        curl -s --output "$subfolder/photo_prod_2.jpg" --cookie "$cookie" $photo_prod_2
    else
	    echo "Pas de photo de production deux"
    fi
	if [[ "$photo_prod_3" ]]; then
	    echo "Recuperation photo de production trois..."
        curl -s --output "$subfolder/photo_prod_3.jpg" --cookie "$cookie" $photo_prod_3
    else
	    echo "Pas de photo de production trois"
    fi
	if [[ "$photo_prod_4" ]]; then
	    echo "Recuperation photo de production quatre..."
        curl -s --output "$subfolder/photo_prod_4.jpg" --cookie "$cookie" $photo_prod_4
    else
	    echo "Pas de photo de production quatre"
    fi
	if [[ "$photo_stand" ]]; then
	    echo "Recuperation photod du stand..."
        curl -s --output "$subfolder/photo_stand.jpg" --cookie "$cookie" $photo_stand
    else
	    echo "Pas de photod du stand"
    fi

	echo "Done!"
	echo ""
done < "$input"
IFS="$OLDIFS"


