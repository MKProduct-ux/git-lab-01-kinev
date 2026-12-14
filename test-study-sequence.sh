#!/bin/bash

math=$(grep -n '1. Mathematics' Program.cs | cut -d: -f1)
programming=$(grep -n '2. Programming' Program.cs | cut -d: -f1)
databases=$(grep -n '3. Databases' Program.cs | cut -d: -f1)

if [[ -z "$math" || -z "$programming" || -z "$databases" ]]; then
    echo "FAIL: Missing course"
    exit 1
fi

if (( math < programming && programming < databases )); then
    echo "PASS: Course sequence is correct"
    exit 0
else
    echo "FAIL: Course sequence is incorrect"
    exit 1
fi