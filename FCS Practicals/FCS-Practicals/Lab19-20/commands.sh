#!/bin/bash
# Lab19-20: Linux Command-Line File Management and Help

mkdir -p Project/docs
cd Project || exit
touch a.txt b.c
cp a.txt backup.txt
mv backup.txt docs/
find . -name "*.c"
wc -l a.txt
file a.txt
cd .. || exit

which gcc
type cd
ls --help | head -n 20
