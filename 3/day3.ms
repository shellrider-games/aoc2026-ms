import "mathUtil"

vecLength = function(v)
    return sqrt(v[0]*v[0] + v[1]*v[1])
end function

FoggyForest = {}
FoggyForest.grid = []
FoggyForest.width = 0
FoggyForest.height = 0

FoggyForest.treeAt = function(x,y)
    if x >= self.width or x < 0 then return false
    if y >= self.height or y < 0 then return false
    return self.grid[y*self.width + x] == "#"
end function

FoggyForest.loadFromFile = function(path)
    self.grid = []
    lines = file.readLines(path)
    numberOfRows = lines.len
    maxNumOfCols = 0
    for line in lines
        if line.len > maxNumOfCols then maxNumOfCols = line.len
        for character in line
            self.grid.push character
        end for
    end for
    self.width = maxNumOfCols
    self.height = numberOfRows
end function

FoggyForest.printForest = function
    for i in range(0, self.grid.len -1)
        print self.grid[i], ""
        if ((i+1) % self.width) == 0 and i != 0 then 
            print
        end if
    end for
end function

FoggyForest.squaresAt = function(x,y)
    if not self.treeAt(x,y) then return 0
    squareCount = 0
    bigger = mathUtil.max(x,y)
    for i in range(1, self.width-bigger-1)
        right = self.treeAt(x+i, y)
        down = self.treeAt(x, y+i)
        diag = self.treeAt(x+i, y+i)
        if self.treeAt(x+i,y) and self.treeAt(x, y+i) and self.treeAt(x+i, y+i) then
            squareCount = squareCount + 1
        end if
    end for
    return squareCount
end function

FoggyForest.allSquares = function
    total = 0
    for x in range(0, self.width-2)
        for y in range(0, self.height-2)
            total = total + self.squaresAt(x,y)
        end for
    end for
    return total
end function

FoggyForest.allTrees = function
    allTrees = []
    for x in range(0,self.width-1)
        for y in range(0,self.height-1)
            if self.treeAt(x,y) then allTrees.push [x,y]
        end for
    end for
    return allTrees
end function

FoggyForest.allVectors = function(x,y)
    if not self.treeAt(x,y) then return
    vectors = []
    for tree in self.allTrees
        if tree[0] == x and tree[1] == y then continue
        vectors.push vsubtract(tree, [x,y])
    end for
    return vectors
end function

vsubtract = function(v1, v2)
    return[v1[0] - v2[0], v1[1] - v2[1]]
end function

dotProduct = function(v1, v2)
    return v1[0] * v2[0] + v1[1] * v2[1]
end function

FoggyForest.findAllSquaresRotated = function
    count = 0
    treeCount = 0
    for tree in self.allTrees
        treeCount = treeCount + 1
        print treeCount + "/" + self.allTrees.len
        vectors = self.allVectors(tree[0], tree[1])
        pairs = vectorPairs(vectors)
        for pair in pairs
            if dotProduct(pair[0], pair[1]) == 0 then
                position = [tree[0] + pair[0][0] + pair[1][0], tree[1] + pair[0][1] + pair[1][1]]
                treeThere = self.treeAt(position[0] , position[1])
                if treeThere then
                    sideA = vecLength(vsubtract([tree[0] + pair[0][0], tree[1]+pair[0][1]], tree))
                    sideB = vecLength(vsubtract(position,[tree[0] + pair[0][0], tree[1]+pair[0][1]]))
                    sideC = vecLength(vsubtract([tree[0] + pair[1][0], tree[1]+pair[1][1]], position))
                    sideD = vecLength(vsubtract(tree, [tree[0] + pair[1][0], tree[1]+pair[1][1]]))
                    if sideA == sideB and sideA == sideC and sideA == sideD then 
                        count = count + 1
                    end if
                end if
            end if
        end for
    end for
    return count * 0.25
end function

vectorPairs = function(vectors)
    vectorPairs = []
    for i in range(0, vectors.len-2)
        for j in range(i+1, vectors.len-1)
            vectorPairs.push [vectors[i], vectors[j]]
        end for
    end for
    return vectorPairs
end function

start = time

ff = new FoggyForest
ff.loadFromFile "input/input.txt"
print "Result: " + ff.findAllSquaresRotated
now = time
print "Ran for: " + (now - start) + "s"

