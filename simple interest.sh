#!/bin/bash
# Simple Interest Calculator

echo "Simple Interest Calculator"
echo "Enter Principal Amount:"
read principal

echo "Enter Rate of Interest (%):"
read rate

echo "Enter Time Period (in years):"
read time

# Calculate Simple Interest = (P * R * T) / 100
interest=$(echo "$principal $rate $time" | awk '{print ($1 * $2 * $3) / 100}')
total=$(echo "$principal $interest" | awk '{print $1 + $2}')

echo "Principal: $principal"
echo "Rate of Interest: $rate%"
echo "Time Period: $time years"
echo "Simple Interest: $interest"
echo "Total Amount: $total"
