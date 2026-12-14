import "qa"

producesSequence = function(program, sequence)
    if program == null or program.len < 1 then return false
    prgIndex = 0
    for i in range(0,sequence.len-1)
        if sequence[i] == "?" then 
            prgIndex = (prgIndex+1) % program.len
            continue
        end if
        if sequence[i] != program[prgIndex] then return false
        prgIndex = (prgIndex+1) % program.len
    end for 
    return true
end function

counterToProgram = function(counter)
    program = ""
    counterList = ""
    while counter > 0
        counterList 
    end while
    colors = ["r", "o", "y", "g", "b", "v"]
    for c in counterList
        program = program + colors[c.val-1]
    end for
    return program
end function

minimumInstructions = function(sequence)
    colors = ["r", "o", "y", "g", "b", "v"]
    programCounter = 1
    programCode = 1
    return programCounter
end function

runTests = function
    qa.assert(producesSequence("rgb", "rgb"), "Input 'rgb' should be able to produce sequence 'rgb'")
    qa.assert(not producesSequence("rgb", "abc"))
    qa.assert(producesSequence("ovyvo", "o??v???y"))
    qa.assert(producesSequence("vr", "?rv"))
    qa.assertEqual(counterToProgram(1), "r")
    qa.assertEqual(counterToProgram(7), "rr")
    //qa.assertEqual(minimumInstructions("rgbrgbrgbr"), 3)
    
end function

runTests