#!/bin/sh
echo "Running the reference..."
./the_gerp proj4-test-dirs/tinyData reference_out < input > output.txt
# print when running ours
echo "Running our test..."
./gerp proj4-test-dirs/tinyData our_out < input > our_output.txt
# print when running ref
echo "Running diff..."
# Expect no output
diff output.txt our_output.txt

# Testing File Names
# proj4-test-dirs/smallGutenberg
# proj4-test-dirs/largeGutenberg