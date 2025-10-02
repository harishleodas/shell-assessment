#!/usr/bin/env bash
# task.sh - create files, concatenate, rename, and report latest files

set -euo pipefail
IFS=$'\n\t'

WORKDIR="my_folder"

echo "==> Creating directory: $WORKDIR"
mkdir -p "$WORKDIR"
cd "$WORKDIR"

# Step 1 & 2: create the first two files with content
echo "This is the content of my_file.txt" > my_file.txt
echo "This is the content of another_file.txt" > another_file.txt

echo "\n==> Content of another_file.txt before concatenation:"
cat another_file.txt

# Step 3: concatenate another_file.txt into my_file.txt
cat another_file.txt >> my_file.txt

echo "\n==> Content of my_file.txt after concatenation:"
cat my_file.txt

# Step 4: list files and directories in current directory
echo "\n==> Listing files (long format):"
ls -l

# Step 5: create 20 .txt files
echo "\n==> Creating 20 text files: file1.txt ... file20.txt"
for i in $(seq 1 20); do
  printf "This is file %d\n" "$i" > "file${i}.txt"
done

TOTAL_FILES=$(ls -1 | wc -l)
echo "\n==> Total files now: $TOTAL_FILES"

# Step 6: rename first 5 .txt files to .yml
echo "\n==> Renaming file1.txt..file5.txt to .yml"
for i in $(seq 1 5); do
  mv "file${i}.txt" "file${i}.yml"
done

echo "\n==> Listing after renaming (long format):"
ls -l

# Step 7: print latest created top 5 files among the total number of files
echo "\n==> Latest 5 files by modification time (newest first):"
ls -1t | head -n 5

echo "\n==> Detailed (ls -lt | head -5):"
ls -lt | head -n 5

echo "\n==> Done. Current directory: $(pwd)"
