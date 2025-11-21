#!/bin/bash

filesdir=$1
searchstr=$2
REQUIRED_ARGS=2

if [ $# -lt $REQUIRED_ARGS ]
then
    echo "ERROR: Arguments not provided." 1>&2
    echo "Script finished with errors."
    exit 1
fi

if [ ! -d $filesdir ]
then
    echo "ERROR: Arguments $filesdir is not a directory." 1>&2
    echo "Script finished with errors."
    exit 1
fi

# get the number of files
num_of_files=$(find $filesdir -type f | wc -l)
num_of_matches=$(grep -r $searchstr $filesdir | wc -l)

echo "The number of files are $num_of_files and the number of matching lines are $num_of_matches"