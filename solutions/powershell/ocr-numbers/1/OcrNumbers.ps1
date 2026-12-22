
Function Invoke-OCR {
    [CmdletBinding()]
    Param(
        [string[]]$Grid
    )

    # Validate the number of rows
    if ($Grid.Count -eq 0 -or $Grid.Count % 4 -ne 0) {
        throw "Number of input lines is not a multiple of four"
    }

    $width = $Grid[0].Length

    # Validate the number of columns
    if ($width -eq 0 -or $width % 3 -ne 0) {
        throw "Number of input columns is not a multiple of three"
    }

    # Ensure that every row has the same width
    foreach ($line in $Grid) {
        if ($line.Length -ne $width) {
            throw "Number of input columns is not a multiple of three or grid has inconsistent row lengths"
        }
    }

    # Define the OCR patterns for digits 0 through 9
    $patterns = @{
        (' _ ', '| |', '|_|', '   ' -join "`n") = '0'
        ('   ', '  |', '  |', '   ' -join "`n") = '1'
        (' _ ', ' _|', '|_ ', '   ' -join "`n") = '2'
        (' _ ', ' _|', ' _|', '   ' -join "`n") = '3'
        ('   ', '|_|', '  |', '   ' -join "`n") = '4'
        (' _ ', '|_ ', ' _|', '   ' -join "`n") = '5'
        (' _ ', '|_ ', '|_|', '   ' -join "`n") = '6'
        (' _ ', '  |', '  |', '   ' -join "`n") = '7'
        (' _ ', '|_|', '|_|', '   ' -join "`n") = '8'
        (' _ ', '|_|', ' _|', '   ' -join "`n") = '9'
    }

    # Store each decoded row of digits
    $results = [System.Collections.Generic.List[string]]::new()

    # Process the grid four rows at a time
    for ($r = 0; $r -lt $Grid.Count; $r += 4) {

        $decoded = [System.Text.StringBuilder]::new()

        # Process each three-column cell
        for ($c = 0; $c -lt $width; $c += 3) {

            # Extract the four rows of the current cell
            $cell = @(
                $Grid[$r].Substring($c, 3)
                $Grid[$r + 1].Substring($c, 3)
                $Grid[$r + 2].Substring($c, 3)
                $Grid[$r + 3].Substring($c, 3)
            ) -join "`n"

            # Identify the digit
            if ($patterns.ContainsKey($cell)) {
                [void]$decoded.Append($patterns[$cell])
            }
            else {
                [void]$decoded.Append('?')
            }
        }

        $results.Add($decoded.ToString())
    }

    # Separate decoded rows with commas
    return ($results -join ',')
}
