import std/[os, strutils, strformat]
import std/lexbase

proc processFile*(file: string, verbose: bool) =
    if verbose:
        echo &"Processing file: {file}"
    
    
    