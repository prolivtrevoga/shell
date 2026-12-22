#!/bin/bash

name=$1
if [ -z "$name" ]; then
    echo 'enter file name'
    exit 1
fi

echo 'd - disassemble'
echo 's - strace'
echo 'q - quit'

read -p "dbg> " A
case $A in
    d)
        objdump -d -M intel "$name"
    ;;
    s)
        strace ./"$name"
    ;;
    q)
        exit 0
    ;;
esac