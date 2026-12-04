Robot = {}
Robot.distance = 0
Robot.currentWaypointIndex = 0
Robot.waypointPattern = ["r", "o", "y", "g", "b", "v"]
Robot.longestPattern = ["r", "v", "b", "g", "y", "o"]
Robot.GoToNextWaypoint = function(waypoint)
    self.distance = self.distance + 1
    self.currentWaypointIndex = (self.currentWaypointIndex + 1) % self.waypointPattern.len
    while waypoint != self.waypointPattern[self.currentWaypointIndex]
        self.distance = self.distance + 1
        self.currentWaypointIndex = (self.currentWaypointIndex + 1) % self.waypointPattern.len
    end while
end function

Robot.travel = function(program)
    for c in program
        self.GoToNextWaypoint c
    end for
end function

Robot.containsAllWaypointTypes = function(program)
    return program.indexOf("r") != null and program.indexOf("o") != null and program.indexOf("y") != null and program.indexOf("g") != null and program.indexOf("b") != null and program.indexOf("v") != null
end function

Robot.rearrangeProgram = function(program)
    countMap = {"r" : 0, "o" : 0, "y" : 0, "g" : 0, "b" : 0, "v" : 0}
    for c in program
        countMap[c] = countMap[c] + 1
    end for
    print countMap
    resultPgr = ""
    for wp in self.longestPattern
        if countMap[wp] == 0 then continue
        for i in range(0,countMap[wp] - 1)
            resultPgr = resultPgr + wp
        end for
        print resultPgr.len
    end for 
    return resultPgr
end function

prg = "yrrvrrrrggrrvogvryryvrgryvyoroyrvrygrrooyggvgrgygooyrrgryoryovryryrrrrrggoryoryryrrvvrrogrryrrvrrrrogvgogrgrggyyyoryrrrvroyoyogvrrrrovgogyyrryorovovyrvovroryroyryryvrrvrrryvoyrgyyyrorgyvrogrvrgrvyvyvryrgyvrrygyryvgvvryyvyyvgrgogoryryrvgrogryrogorgrrrrrgoyvryvrororgvrooryrgyyvvooyyvorvrroovoggyyyvrvvyvyrrgrrgrvrvvyyyryygygrrgvrorryvrryyyrrooovgvggroryorgrrogryrvryoggvorgvyyryyygoorvooryorgryrryvrogyorrryvgvrvvyyryyygvyvoorrgvrgyyryryyrvorovryryvrrvryrryrggryvryorvrvoyogggovyvyrrryrggyyryygvvyoyorgyvrvvyrggygrrvygrggryyoyygvoyyorryrrggovoryorvgyggyyvororgoyrgyrgovoryvrorrryoygryggorvrroygyorrvrvyrgyyryygggyyryovrgryryrgorygrrygyvvogyvrgvyrgrvyyogrggrovrovrrryrvrgyrrrgrgrvryorgyyrvyyyorvogrryvvryyovogvogggogyoyryryvrgryygrrovvyrogoggrovovryvvyrygvgoogggyovyvrryogrrovroyrgyggggyryyryygvyroyrrrggryvgvyyggyvrrovyvvgyrgrvgrogvryyvvryyoryggvyroggygrgvygorvgryrrgrgrorrvoovyyoyvrrvyyoryrogroggoyyorryroyor"

testRobot = new Robot
testRobot.travel prg

print testRobot.distance

secondRobot = new Robot
secondRobot.travel(secondRobot.rearrangeProgram(prg))
print secondRobot.rearrangeProgram(prg)
print secondRobot.distance