#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    #exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    # TODO: DECOMPRESS $ARCHIVE USING GZIP
    echo "decompressing with gzip"
    gunzip $ARCHIVE
elif [[ "$ARCHIVE" == *.xz ]]; then
    # TODO: DECOMPRESS $ARCHIVE USING XZ
    echo "decompressing with xz"
    unxz $ARCHIVE 
elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # TODO: DECOMPRESS $ARCHIVE USING BZIP2
    echo "decompressing with bzip2"
    bzip2 -d $ARCHIVE
elif [[ "$ARCHIVE" == *.zip ]]; then
    # TODO: DECOMPRESS $ARCHIVE USING ZIP
    echo "decompressing with zip"
    unzip $ARCHIVE
elif [[ "$ARCHIVE" == *.tar ]]; then
    # TODO: EXTRACT $ARCHIVE USING TAR WITH DECOMPRESSION
    echo "decompressing with tar"
    tar -xzvf $ARCHIVE
else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# TODO: COMPUTE THE MD5SUM HASH OF $FILE AND COMPARE IT TO HASH
    md5sum -c $HASH