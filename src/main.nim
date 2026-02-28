# Main script for Arcane programming language
# made using Nim

# This is the main entry point for the Nim compiler. It handles command-line

# Imports and initialization

import std/[parseopt, os, strutils, strformat]
import system/interpreters

# Var and Consts

var
    inputFile: string
    verbose: bool = false

const
    version = "0.1.0"

let
    params = @["--input","--output", "--help", "--version", "--verbose"]

# Functions

## version
proc showVersion() =
    echo &"Arcane Programming Language - Version {version}"

## help
proc showHelp() =
    echo "Usage: arcane [options] <input_file>"

## Command-line parsing

for kind, key, value in getopt(params):
    case kind
    of cmdArgument:
        inputFile = key
    of cmdLongOption, cmdShortOption:
        case key
        of "--help", "-h":
            showHelp()
        of "--version", "-v":
            showVersion()
        of "--verbose", "-V":
            verbose = true
        else:
            echo &"Unknown option: {key}"
            showHelp()
            quit(1)
        
    of cmdEnd: assert(false)
if inputFile == "":
    showHelp()
    quit(1)

# Successful 
processFile(inputFile, verbose)
    


