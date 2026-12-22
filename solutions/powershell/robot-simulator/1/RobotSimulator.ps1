
Enum Direction {
    NORTH = 0
    EAST  = 1
    SOUTH = 2
    WEST  = 3
}

Class Robot {

    [Direction]$Direction

    hidden [int]$X
    hidden [int]$Y

    # Default constructor
    Robot() {
        $this.Direction = [Direction]::NORTH
        $this.X = 0
        $this.Y = 0
    }

    # Parameterized constructor
    Robot([string]$facing, [object]$x, [object]$y) {

        # Validate direction
        if ($facing -notin @('NORTH', 'EAST', 'SOUTH', 'WEST')) {
            throw "Error: Invalid direction"
        }

        # Validate X coordinate
        if ($null -eq $x -or $x -isnot [int]) {
            throw "Error: Invalid X position"
        }

        # Validate Y coordinate
        if ($null -eq $y -or $y -isnot [int]) {
            throw "Error: Invalid Y position"
        }

        # Initialize robot state
        $this.Direction = [Direction]$facing
        $this.X = $x
        $this.Y = $y
    }

    # Turn clockwise
    hidden [void] TurnRight() {

        $this.Direction = [Direction](
            ([int]$this.Direction + 1) % 4
        )
    }

    # Turn counterclockwise
    hidden [void] TurnLeft() {

        $this.Direction = [Direction](
            ([int]$this.Direction + 3) % 4
        )
    }

    # Advance one position
    hidden [void] Advance() {

        switch ($this.Direction) {

            ([Direction]::NORTH) {
                $this.Y++
            }

            ([Direction]::EAST) {
                $this.X++
            }

            ([Direction]::SOUTH) {
                $this.Y--
            }

            ([Direction]::WEST) {
                $this.X--
            }
        }
    }

    # Process movement instructions
    [void] Move([string]$Instruction) {

        # Validate the entire instruction string
        if ($Instruction -cmatch '[^RLA]') {
            throw "Error: Invalid instruction"
        }

        foreach ($command in $Instruction.ToCharArray()) {

            switch ($command) {

                'R' {
                    $this.TurnRight()
                }

                'L' {
                    $this.TurnLeft()
                }

                'A' {
                    $this.Advance()
                }
            }
        }
    }

    # Return the current coordinates
    [int[]] GetPosition() {

        return @($this.X, $this.Y)
    }
}
