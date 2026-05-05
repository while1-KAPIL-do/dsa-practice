#!/bin/bash

CLASS=$1

echo "Compiling..."

docker run --rm -v $(pwd):/app -w /app java-dsa \
bash -c "find src -name '*.java' > sources.txt && javac -d . @sources.txt"

echo "Running $CLASS ..."

docker run --rm -v $(pwd):/app -w /app java-dsa \
java $CLASS