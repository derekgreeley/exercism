
Function Get-Lyric {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory)]
        [ValidateRange(1, 10)]
        [int]$Start,

        [ValidateRange(1, 10)]
        [int]$Take = 1
    )

    # Validate the number of verses requested
    if ($Take -gt $Start) {
        throw "You can't take more bottle than what you started with."
    }

    # Map numbers to their written equivalents
    $numbers = @(
        "no",
        "one",
        "two",
        "three",
        "four",
        "five",
        "six",
        "seven",
        "eight",
        "nine",
        "ten"
    )

    # Store the generated verses
    $verses = @()

    for ($i = $Start; $i -gt ($Start - $Take); $i--) {

        # Determine the current and remaining bottle counts
        $current = $numbers[$i]
        $remaining = $numbers[$i - 1]

        # Capitalize the first word of the verse
        $current = $current.Substring(0, 1).ToUpper() +
                   $current.Substring(1)

        # Determine singular or plural for current bottles
        $currentNoun = if ($i -eq 1) {
            "bottle"
        }
        else {
            "bottles"
        }

        # Determine singular or plural for remaining bottles
        $remainingNoun = if (($i - 1) -eq 1) {
            "bottle"
        }
        else {
            "bottles"
        }

        # Generate the four lines of the verse
        $verse = @(
            "$current green $currentNoun hanging on the wall,"
            "$current green $currentNoun hanging on the wall,"
            "And if one green bottle should accidentally fall,"
            "There'll be $remaining green $remainingNoun hanging on the wall."
        ) -join "`n"

        # Add the completed verse
        $verses += $verse
    }

    # Separate verses with a single blank line
    return ($verses -join "`n`n")
}
