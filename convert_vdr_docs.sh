#!/usr/bin/bash

MANDOC=mandoc

VDR_REPO_PREFIX="http://git.tvdr.de/?p=vdr.git;a=blob_plain;f="

mkdir tmp
wget "${VDR_REPO_PREFIX}vdr.1" -O "tmp/vdr.1"


