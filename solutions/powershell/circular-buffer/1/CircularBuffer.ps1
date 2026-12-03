
Class CircularBuffer {

    hidden [object[]]$Buffer
    hidden [int]$Capacity
    hidden [int]$ReadIndex
    hidden [int]$WriteIndex
    hidden [int]$Count

    # Constructor
    CircularBuffer([int]$capacity) {

        if ($capacity -le 0) {
            throw "Buffer capacity must be greater than zero"
        }

        $this.Capacity = $capacity
        $this.Buffer = [object[]]::new($capacity)

        $this.ReadIndex = 0
        $this.WriteIndex = 0
        $this.Count = 0
    }

    # Write a new value into the buffer
    [void] Write([object]$value) {

        if ($this.Count -eq $this.Capacity) {
            throw "BufferError: Circular buffer is full"
        }

        $this.Buffer[$this.WriteIndex] = $value

        # Advance the write pointer
        $this.WriteIndex = ($this.WriteIndex + 1) % $this.Capacity

        $this.Count++
    }

    # Read and remove the oldest value
    [object] Read() {

        if ($this.Count -eq 0) {
            throw "BufferError: Circular buffer is empty"
        }

        $value = $this.Buffer[$this.ReadIndex]

        # Clear the slot
        $this.Buffer[$this.ReadIndex] = $null

        # Advance the read pointer
        $this.ReadIndex = ($this.ReadIndex + 1) % $this.Capacity

        $this.Count--

        return $value
    }

    # Write a value, replacing the oldest if full
    [void] Overwrite([object]$value) {

        if ($this.Count -eq $this.Capacity) {

            # Discard the oldest value
            [void]$this.Read()
        }

        # Write the new value
        $this.Write($value)
    }

    # Reset the buffer
    [void] Clear() {

        [Array]::Clear(
            $this.Buffer,
            0,
            $this.Capacity
        )

        $this.ReadIndex = 0
        $this.WriteIndex = 0
        $this.Count = 0
    }
}

