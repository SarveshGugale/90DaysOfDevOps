#!/bin/bash

greet () {

    name=$1
    surname=$2
    echo "hello , $name $surname"
}

add () {

    num1=$1
    num2=$2

    sum=$(( num1 + num2 ))
    echo "sum: $sum"
}

greet "Sarvesh" "Gugale"
add 10 20