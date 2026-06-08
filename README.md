/**********************************************************

2023
* Project 4: gerp
* CS 15
* README
* Author: Toki Eashir & Anh Hoang
****************
*****************************************/


Program purpose:
----------------

    Indexes and Searches through all the files in a given directory and finds 
    the given string(word). The program will behave similarly to the unix grep 
    program, which can search through all the files in a directory and look for 
    a sequence of characters. The results are stored in an output file.

Acknowledgements:
-----------------
    - TAs saved our lives <3 @i Ellis is an ANGEL <3
    - the deadline extension (not enough)
    - cplusplus.com for looking up library functions.
    - Class notes and Piazza
    - hodge food. so good.

Files:
------

unit_tests.h: Contains functions tests from Phase 1 and Hashmap.cpp tests
              from Phase 2.

stringProcessing.h: Contains the function declarations for the stripNonAlphaNum
                    function.

stringProcessing.cpp: Contains the function definitions for the stripNonAlphaNum
                      function, which removes all leading and trailing 
                      non-alphanumeric characters from the given string.

main.cpp: Makes a gerp object and calls run() to start the program.

gerp.h: Declares the Gerp Class and holds function declarations for gerp.cpp.

gerp.cpp: Defines the run() function which contains the query loop.

hashmap.cpp: Holds the function definitions of hashmap.h. This file contains the
             implementation of HashMap class, Files, Entry, Value, Location 
             strucsts, functions and helpers that deal with query commands from 
             gerp.cpp.

hashmap.h: Holds the function declarations of hashmap.h.

Compile/run:
------------
    - Compile using:
        make 
    - Run executable with:
        ./gerp [inputDirectory] [outputFile]

Architectural overview:
-----------------------
    In this week's architectural digest, the program architecture primarily
    relies on the Vector class from the C++ library. All structs are declared
    and used in hashmap.h.

    The struct Files stores the filepath of and all the lines in the file
    stored in a vector of strings. 

    Each word is stored as an entry and contains a vector of Location
    structs which stores the indexes of filepath and line-number for fast
    access.

    The lowercase version of each word is stored in the Value, whereas the Value
    struct contains a vector of Entry to store each variation of a given string.
    
    The chaining method is used to handle collisions, so the Hashmap 
    is a vector that holds a vector of Values.
    
    To maintain average O(1) efficiency, the table expands when the load
    factor is greater than 0.75. It expands by doubling in size and rehashing
    all the Values into indexes in the new table.

Data structures:
----------------

    A Hashmap is a data structure that maps keys to values.
    The functional library is used to generate hash values and the returned
    number is modded by the current capacity to get the Index.
    In gerp, we created a hashmap using a vector of vector.

    std::set is a type of associative container in which each element has to 
    be unique because the value of the element identifies it. The values are 
    stored in a specific sorted order. We used this to make sure that 
    the insensitive edge case ("ha ha Ha 3" and "We WE we wE") prints 
    correctly.

    A recursive algorithm was used in the TraverseTree function when 
    building the files vector.
    

Testing:
--------

    Phase 1:

    All Phase 1 Tests were done in unit_tests.h. More detailed information
    is available in the function contracts for each test.
    We made a copy of the tinyData directory onto our computer and added 
    files and folders specified to our testing needs inside it to run our 
    program on that directory and test for cases.

    Phase 2:

    In-file testing: Throughout writing hashmap.cpp, we made a printTable() 
    function which prints out all the elements in the hash map. This helped us
    make sure that the entries are inserted correctly into the hash map.

    Unit testing: 
    - buildfile() tested buildFileVector() by building a hashmap from the 
    tinyData directory, which is the version of tinyData that is copied on our 
    halligan account.
    - test_hashkey() helped us test getHashIndex() to make sure that
    the word with the same lowercased values gets hashed into the right index
    - Entry_exist_test() tests the entry_exist() function, which compares 2 
    locations

    Diff testing (such edgy cases!):

    - we made input2.txt to test gerp with, which has repeated words with 
    the  same key in the same line and filepath ("aa aa aa"), repeated words 
    with different casings in the same line and filepath ("ha ha Ha 3" and 
    "We WE we wE") to make sure that search sensitive and insensitive prints 
    out the correct output (each line that the query appears in only prints 
    once). 
    - with input, we tested normal sensitive and insensitive cases and words 
    that we don't think would appear in the hash map (kaboosh and @i tuftsslug)
    and queried strings with special characters at the end.
    

Distress Signal:
    SOS
    Last report: 11:42 PM 4/30/23
    We are still diffing and waiting for our program to finish running.

Time spent on assignment:
-------------------------
 ~Way too many: 30++++++ (conservatively)
