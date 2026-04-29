#!/bin/bash

echo "=========================== Tema 2 / PCLP2 / 2026 =========================="

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
cd "$ROOT_DIR" || { echo -e "Can't find root folder!"; exit 1; }

TASKS=("task1" "task2" "task3" "task4")

for TASK in "${TASKS[@]}"; do
    if [ -d "src/$TASK" ]; then
        # clean then make
        make clean -C "src/$TASK" #> /dev/null 2>&1
        make -C "src/$TASK" #> /dev/null 2>&1
        
        if [ $? -ne 0 ]; then
            echo "Compilation failed for $TASK!"
            exit 1
        fi
    else
        echo "Directory src/$TASK not found!"
        exit 1
    fi
done

TOTAL_SCORE=0


echo "----------------------------- TASK 1 ------------------------------"
TASK1_SCORE=0
NUM_TESTS=5
POINTS_PER_TEST=4

# move to task dir
cd src/task1
# make output dir
mkdir -p output

if [ ! -f "./my_vector_checker" ]; then
    echo -e "Checker not found\n"
else
	echo -e "Checker found\n"

# cleaning
make clean

# return to root dir
cd ../../

echo "----------------------------- TASK 2 ------------------------------"
TASK2_SCORE=0
NUM_TESTS=5
POINTS_PER_TEST=4

# move to task dir
cd src/task2
# make output dir
mkdir -p output

if [ ! -f "./reverse_polish_notation_checker" ]; then
    echo -e "Checker not found\n"
else
	echo -e "Checker found\n"

# cleaning
make clean

# return to root dir
cd ../../

echo "----------------------------- TASK 3 ------------------------------"
TASK3_SCORE=0
NUM_TESTS=5
POINTS_PER_TEST=5

# move to task dir
cd src/task3
# make output dir
mkdir -p output

if [ ! -f "./my_printf_checker" ]; then
    echo -e "Checker not found\n"
else
	echo -e "Checker found\n"

# cleaning
make clean

# return to root dir
cd ../../

echo "--------------------------- TASK 4 - 1 ----------------------------"
TASK4_1_SCORE=0
NUM_TESTS=5
POINTS_PER_TEST=1

# move to task dir
cd src/task4
# make output dir
mkdir -p output

if [ ! -f "./langford_checker" ]; then
    echo -e "Checker not found\n"
else
	echo -e "Checker found\n"

# cleaning
make clean

# return to root dir
cd ../../

echo "--------------------------- TASK 4 - 2 ----------------------------"
TASK4_2_SCORE=0
NUM_TESTS=5
POINTS_PER_TEST=6

# move to task dir
cd src/task4
# make output dir
mkdir -p output

if [ ! -f "./langford_checker" ]; then
    echo -e "Checker not found\n"
else
	echo -e "Checker found\n"

# cleaning
make clean

# return to root dir
cd ../../
