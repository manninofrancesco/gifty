#!/bin/bash

# Script to extract all screen.png files from to_extract folder
# and rename them based on their parent folder name

SOURCE_DIR="to_extract"
OUTPUT_DIR="extracted_screens"

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Find all screen.png files in subdirectories
find "$SOURCE_DIR" -name "screen.png" -type f | while read -r file; do
    # Get the parent folder name
    parent_folder=$(basename "$(dirname "$file")")
    
    # Create the new filename based on parent folder name
    new_filename="${parent_folder}.png"
    output_path="$OUTPUT_DIR/$new_filename"
    
    # Copy the file to the output directory with the new name
    echo "Copying $file -> $output_path"
    cp "$file" "$output_path"
done

echo "Extraction complete! Files are in $OUTPUT_DIR/"

