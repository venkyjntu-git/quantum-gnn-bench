#!/bin/bash

# Script to extract all .qasm files from subdirectories and copy them to one directory
# with unique naming: subdirectoryname_uniqueno_filename.qasm

# Set the output directory name
OUTPUT_DIR="qasmbench"

# Create the output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Initialize counter for unique numbering
counter=1

# Find all .qasm files recursively from current directory
find . -type f -name "*.qasm" | while read -r filepath; do
    # Get the directory path relative to current directory
    dirpath=$(dirname "$filepath")
    
    # Remove leading "./" from path
    dirpath=${dirpath#./}
    
    # Get the filename
    filename=$(basename "$filepath")
    
    # If file is in current directory, use "root" as subdirectory name
    if [ "$dirpath" = "." ]; then
        subdir_name="root"
    else
        # Replace slashes with underscores in directory path
        subdir_name=$(echo "$dirpath" | tr '/' '_')
    fi
    
    # Create new filename: subdirectoryname_uniqueno_originalfilename.qasm
    # Extract base name without .qasm extension
    base_name="${filename%.qasm}"
    new_filename="${subdir_name}_${counter}_${base_name}.qasm"
    
    # Copy the file with new name
    cp "$filepath" "$OUTPUT_DIR/$new_filename"
    
    echo "Copied: $filepath -> $OUTPUT_DIR/$new_filename"
    
    # Increment counter
    ((counter++))
done

echo ""
echo "Extraction complete!"
echo "Total files copied: $((counter - 1))"
echo "Files are located in: $OUTPUT_DIR/"