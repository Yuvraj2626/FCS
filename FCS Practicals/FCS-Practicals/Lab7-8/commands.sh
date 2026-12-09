#!/bin/bash
# Lab7-8: Basic Linux Commands

mkdir SampleFolder
ls
rmdir SampleFolder
ls

touch Sample.txt
echo "The Legend of Zelda." > Sample.txt
cat Sample.txt
cp Sample.txt Copy.txt
mv Copy.txt Renamed.txt
rm Renamed.txt
echo "Lab complete" | grep Lab

which gcc
whatis ls
