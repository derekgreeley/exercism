
class Clock {

    hidden [int]$TotalMinutes

    # Constructor
    Clock([int]$hours, [int]$minutes) {

        $total = ([long]$hours * 60) + $minutes

        # Normalize time to a 24-hour period
        $this.TotalMinutes = (($total % 1440) + 1440) % 1440
    }

    # Add or subtract minutes
    [Clock] Add([int]$minutes) {

        $total = [long]$this.TotalMinutes + $minutes

        $this.TotalMinutes = (($total % 1440) + 1440) % 1440

        return $this
    }

    # Convert clock to HH:mm format
    [string] ToString() {

        $hours = [int][Math]::Floor($this.TotalMinutes / 60)
        $minutes = $this.TotalMinutes % 60

        return ("{0:D2}:{1:D2}" -f $hours, $minutes)
    }

    # Compare two clocks
    [bool] Equals([object]$other) {

        if ($other -isnot [Clock]) {
            return $false
        }

        return ($this.TotalMinutes -eq $other.TotalMinutes)
    }

    # Maintain consistency with Equals()
    [int] GetHashCode() {

        return $this.TotalMinutes
    }
}
