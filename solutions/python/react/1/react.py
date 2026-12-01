class InputCell:
    def __init__(self, initial_value):
        self._value = initial_value
        self._dependents = set()
        self._depth = 0

    @property
    def value(self):
        return self._value

    @value.setter
    def value(self, new_value):
        if self._value == new_value:
            return

        self._value = new_value

        # Collect all affected compute cells.
        affected = set()
        pending = list(self._dependents)

        while pending:
            cell = pending.pop()

            if cell not in affected:
                affected.add(cell)
                pending.extend(cell._dependents)

        # Update dependencies before the cells that use them.
        ordered = sorted(
            affected,
            key=lambda cell: cell._depth
        )

        changed = []

        # Recalculate all affected cells.
        for cell in ordered:
            old_value = cell._value
            cell._recalculate()

            if cell._value != old_value:
                changed.append(cell)

        # Notify callbacks only after the system is stable.
        for cell in changed:
            for callback in list(cell._callbacks):
                callback(cell.value)


class ComputeCell:
    def __init__(self, inputs, compute_function):
        self._inputs = list(inputs)
        self._compute_function = compute_function
        self._dependents = set()
        self._callbacks = set()

        self._depth = 1 + max(
            (cell._depth for cell in self._inputs),
            default=0
        )

        self._recalculate()

        # Register this cell with each of its dependencies.
        for cell in self._inputs:
            cell._dependents.add(self)

    @property
    def value(self):
        return self._value

    def _recalculate(self):
        self._value = self._compute_function(
            [cell.value for cell in self._inputs]
        )

    def add_callback(self, callback):
        self._callbacks.add(callback)

    def remove_callback(self, callback):
        self._callbacks.discard(callback)