#!/bin/bash

if [[ "$#" -gt 0 ]]; then
    folder="$1"
else
    folder="."
fi

if [[ -d "$folder" ]]; then
    abs_folder=$(cd "$folder" && pwd)
    echo "Organising $abs_folder "
    files_moved_count=0

    #sorting items directly inside the folder.
    for file in "$folder"/*; do

            # Skip items that are not files and ignore folders
            if [[ -f "$file" ]] && [[ ! -L "$file" ]]; then

                # Get the filename from the full path
                filename="${file##*/}"

                # Extract the file extension
                extension="${filename##*.}"

                # Convert the extension to lowercase
                extension="${extension,,}"

                # Determine the category of the file
                if [ "$filename" = "$extension" ]; then
                    category="Other"
            else
                #determine the category based on the extensions
                case "$extension" in
                    jpg|jpeg|png|gif|webp)
                        category="Images"
                        ;;
                    pdf|doc|docx|txt|xlsx|pptx)
                        category="Documents"
                        ;;
                    mp3|wav|m4a)
                        category="Audio"
                        ;;
                    mp4|mkv|mov)
                        category="Video"
                        ;;
                    zip|rar|tar|gz)
                        category="Archives"
                        ;;
                    *)
                        category="Other"
                        ;;
                esac
                
                fi

                # Display the filename and its category
                target_dir="$folder/$category"
                mkdir -p "$target_dir"

                target_file="$target_dir/$filename"
                counter=1
                raw_ext="${filename##*.}"
                base_name="${filename%.*}"

                while [[ -f "$target_file" ]]; do
                    if [[ "$filename" == "$raw_ext" ]]; then
                        target_file="$target_dir/${filename}(${counter})"
                    else
                        target_file="$target_dir/${base_name}(${counter}).${raw_ext}"
                    fi
                    ((counter++))
                done

            # Extract the final destination filename for logging
            final_filename="${target_file##*/}"

            # Move the file to its final, unique destination
            mv "$file" "$target_file"

             #Print each individual move
            if [ "$filename" = "$final_filename" ]; then
                echo "Moved:  $filename -> $category/"
            else
                echo "Renamed & Moved: $filename -> $category/$final_filename"
            fi

            # Increment final summary counter
            ((files_moved_count++))

        fi
    done

    echo "Done: $files_moved_count files moved"
else
    echo "Error: Folder '$folder' does not exist." >&2
    exit 1
fi
