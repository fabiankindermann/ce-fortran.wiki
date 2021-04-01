#/bin/bash

# delete all subfolders
rm -r -- ./*/
rm "Toolbox-Documentation.md"
rm "_sidebar.md"

touch "Toolbox-Documentation.md"
touch "_sidebar.md"

echo "[**HOME**](Home)  " >> "_sidebar.md"
echo "» **Toolbox Documentation**  " >> "_sidebar.md"

# go through structure file one-by-one
while read line; do	

    if [ "${line:0:1}" == "-" ] 
    then

        # draw respective site from ce-fortran
        url="https://www.ce-fortran.com/${line:2}/"
        curl -o "${folder}/${line:2}.html" --silent  "$url"
        writeit=0

        # add entry to overview file
        echo "- [\`${line:2}\`](${line:2})" >> "$folder/$file.md"
        echo "- [\`${line:2}\`](${line:2})" >> "$folder/_sidebar.md"

        # create subfile
        touch "${folder}/${line:2}.md"
        
        # mathmode
        mathmode=0
        while IFS= read -r linein; do

            # end extraction part
            if [[ ${linein} == *'<p><a href="https://www.ce-fortran.com/toolbox-documentation/">&larr; back</a></p>'* ]]
            then
                writeit=0
            fi

            # extract
            if [ ${writeit} -eq 1 ]
            then
                if [[ ${linein} == '$$<'* ]]
                then

                    # enter or exit math mode
                    if [ $mathmode -eq 0 ]
                    then
                        printf "%s" "<p style=\"text-align:center\"><img src=\"https://render.githubusercontent.com/render/math?math=" >> "${folder}/${line:2}.md"
                        mathmode=1
                    else
                        printf "%s\n" "\"></p>" >> "${folder}/${line:2}.md"
                        mathmode=0
                    fi

                # otherwise write standard output
                else
                    lineout=$(sed -e 's/<h4>/<h2>/g' -e 's/<\/h4>/<\/h2>/g' -e 's/<h3>/<h2>/g' -e 's/<\/h3>/<\/h2>/g' <<< ${linein})
                    lineout=$(sed -e 's/\\(/<img src=\"https:\/\/render.githubusercontent.com\/render\/math?math=/g' <<< ${lineout})
                    lineout=$(sed -e 's/\\)/\">/g' <<< ${lineout})
                    lineout=$(sed -e 's/style=\"color: #eeeeee\"//g' <<< ${lineout})

                    # delete <br /> from math mode
                    if [ $mathmode -eq 1 ]
                    then
                        lineout=$(sed -e 's/<br \/>//g' -e 's/&#8211;/-/g' <<< ${lineout})
                        printf "%s" "$lineout" >> "${folder}/${line:2}.md"
                    else
                        printf "%s\n" "$lineout" >> "${folder}/${line:2}.md"
                    fi
                fi
            fi

            # start extraction part
            if [[ ${linein} == *'<div class="entry-content">'* ]]
            then
                writeit=1
            fi
        done < "${folder}/${line:2}.html"

        # delete html file
        rm -f "${folder}/${line:2}.html"

    else
        # extract file and folder
        file=$(sed -e 's/[a-zA-Z0-9-]*(//' -e 's/)//' <<< "$line")
        folder=$(sed 's/([a-zA-Z0-9-]*)//' <<< "$line")
        mkdir -p $folder

        # generate overview file
        touch "$folder/$file.md"

        # generate sidebar in subfolder
        sidebar=$(sed -e 's/-/ /g' <<< "$file")
        touch "$folder/_sidebar.md"
        echo "[**HOME**](Home)  " >>  "$folder/_sidebar.md"
        echo "» [Toolbox Documentation](Toolbox-Documentation)  " >> "$folder/_sidebar.md"        
        echo "» **$sidebar**  " >> "$folder/_sidebar.md"

        # add to regular sidebar and overview file
        echo "- [$sidebar]($file)" >> "_sidebar.md"
        echo "- [$sidebar]($file)" >> "Toolbox-Documentation.md"
    fi
    
done < "structure.txt"