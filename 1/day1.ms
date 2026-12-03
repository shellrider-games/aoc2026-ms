import "stringUtil"

path = "input/input.txt"
lines = file.readLines(path)

idcounts = {}
for id in lines
    if idcounts.hasIndex(id) then
         idcounts[id] = idcounts[id] + 1
    else
        idcounts.push id
    end if
end for

largestID = function
    largestValue = 0
    largestKey = -1
    for kv in idcounts
        if kv.value > largestValue then
            largestValue = kv.value
            largestKey = kv.key
        end if
    end for
    return largestKey
end function

lowestID = function
    lowestValue = lines.len
    lowestKey = -1
    for kv in idcounts
        if kv.value < lowestValue then
            lowestValue = kv.value
            lowestKey = kv.key
        end if
    end for
    return lowestKey
end function

largest0 = largestID
idcounts.remove largest0
largest1 = largestID
idcounts.remove largest1
largest2 = largestID

result = largest0.val * largest1.val * largest2.val

print "Part 1 result: " +  result

idcounts = {}
for id in lines
    if idcounts.hasIndex(id) then
         idcounts[id] = idcounts[id] + 1
    else
        idcounts.push id
    end if
end for

lowest0 = lowestID
idcounts.remove lowest0
lowest1 = lowestID
idcounts.remove lowest1
lowest2 = lowestID

result2 = lowest0.val * lowest1.val * lowest2.val

print "Part 2 result: " + result2

