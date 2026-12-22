
Function Get-PythagoreanTriplet {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory)]
        [int]$Sum
    )

    # No triplets exist below 12 or for odd sums
    if ($Sum -lt 12 -or $Sum % 2 -ne 0) {
        return @()
    }

    $n = [long]$Sum

    # The smallest side must be less than one-third
    # of the total perimeter
    for ($a = 1; 3 * $a -lt $n; $a++) {

        # Calculate b using the derived equation
        $numerator = $n * ($n - 2 * $a)
        $denominator = 2 * ($n - $a)

        # Skip non-integer solutions
        if ($numerator % $denominator -ne 0) {
            continue
        }

        $b = [long]($numerator / $denominator)

        # Calculate the remaining side
        $c = $n - $a - $b

        # Verify ordering and the Pythagorean theorem
        if (
            $a -lt $b -and
            $b -lt $c -and
            ([long]$a * $a + $b * $b) -eq ($c * $c)
        ) {
            # Preserve each triplet as a separate array
            Write-Output -NoEnumerate @(
                [int]$a,
                [int]$b,
                [int]$c
            )
        }
    }
}
