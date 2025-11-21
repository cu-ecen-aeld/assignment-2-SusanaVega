#!/bin/bash

write_file=$1 #full path to a file
write_str=$2 # text string which will be written within write_file
REQUIRED_ARGS=2 # Arguments expected

# Exits with value 1 error and print statements if any of the arguments above were not specified
if [ $# -lt $REQUIRED_ARGS ]
then
    echo "ERROR: Arguments not provided." >&2
    echo "Script finished with errors."
    exit 1
fi

dir_path="$(dirname $write_file)"
file_name="$(basename $write_file)"
echo $write_file 
echo $dir_path 
echo $file_name

# if [ ! -d $filesdir ]
# then
#     echo "ERROR: Arguments $filesdir is not a directory." >&2
#     echo "Script finished with errors."
#     exit 1
# fi



# Creates a new file with name and path writefile with content writestr
mkdir -p $dir_path  && touch $write_file

# Ensure the file was created
if test -f $write_file; then
    echo "The file was created"
    # Add content from write_str
    echo $write_str > $write_file
    echo "************"
    cat $write_file
    echo "************"
    exit 0
else
    echo "The file was not created"
    exit 1
fi