#!/bin/bash
# Lab9-10: Directory-Oriented Commands

pwd
mkdir Lab
mkdir -v Lab/Week1
mkdir -p Lab/Week1/Session1/Notes
cd Lab/Week1/Session1 || exit
pwd
cd ../.. || exit
pwd
cd - || exit
rmdir Notes
cd ~ || exit
rmdir -p Lab/Week1/Session1
ls
