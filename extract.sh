#!/bin/bash

# Check that the correct number of arguments was provided
if [ "$#" -ne 2 ]; then
    echo "Error: Please provide a compressed file and a hash file."
    echo "Usage: /bin/bash extract.sh <compressed_file> <hash_file>"
    exit 1
fi

# Store the arguments in variables
compressed_file="$1"
hash_file="$2"

# Check that both files exist
if [ ! -f "$compressed_file" ]; then
    echo "Error: Compressed file does not exist."
    exit 1
fi

if [ ! -f "$hash_file" ]; then
    echo "Error: Hash file does not exist."
    exit 1
fi

# Extract the file based on its extension
echo "Starting extraction of $compressed_file..."

case "$compressed_file" in

    *.gz)
        echo "Extracting using gzip..."
        gunzip -kf "$compressed_file"
        output_file="${compressed_file%.gz}"
        ;;

    *.xz)
        echo "Extracting using xz..."
        xz -dkf "$compressed_file"
        output_file="${compressed_file%.xz}"
        ;;

    *.bz2)
        echo "Extracting using bzip2..."
        bunzip2 -kf "$compressed_file"
        output_file="${compressed_file%.bz2}"
        ;;

    *.zip)
        echo "Extracting using zip..."
        unzip -o "$compressed_file"
        output_file="${compressed_file%.zip}"
        ;;

    *.tar)
        echo "Extracting using tar..."
        tar -xf "$compressed_file"
        output_file="${compressed_file%.tar}"
        ;;

    *)
        echo "Error: Unsupported compression format."
        exit 1
        ;;
esac

# Check whether extraction was successful
if [ ! -f "$output_file" ]; then
    echo "Error: Extracted file could not be found: $output_file"
    exit 1
fi

echo "Extraction completed successfully!"
echo "Extracted file: $output_file"

# Compute the MD5 hash of the extracted file
echo "Computing the MD5 hash..."
actual_hash=$(md5sum "$output_file" | awk '{print $1}')

# Read the expected MD5 hash from the provided hash file
echo "Reading the original MD5 hash..."
expected_hash=$(awk 'NR==1 {print $1}' "$hash_file")

# Compare the two MD5 hashes
echo "Comparing the MD5 hashes..."

if [ "$actual_hash" = "$expected_hash" ]; then
    echo "SUCCESS: The MD5 hashes match!"
    echo "The extracted file is identical to the original file."
else
    echo "ERROR: The MD5 hashes do not match!"
    echo "Expected hash: $expected_hash"
    echo "Actual hash: $actual_hash"
    exit 1
fi

echo "All extraction and verification steps completed!"