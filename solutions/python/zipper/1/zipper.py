from copy import deepcopy


class Zipper:
    def __init__(self, focus, breadcrumbs=()):
        self._focus = focus
        self._breadcrumbs = breadcrumbs

    @staticmethod
    def from_tree(tree):
        return Zipper(deepcopy(tree))

    def value(self):
        return deepcopy(self._focus["value"])

    def set_value(self, value):
        new_focus = self._focus.copy()
        new_focus["value"] = deepcopy(value)

        return Zipper(new_focus, self._breadcrumbs)

    def left(self):
        return self._move("left")

    def set_left(self, tree):
        new_focus = self._focus.copy()
        new_focus["left"] = deepcopy(tree)

        return Zipper(new_focus, self._breadcrumbs)

    def right(self):
        return self._move("right")

    def set_right(self, tree):
        new_focus = self._focus.copy()
        new_focus["right"] = deepcopy(tree)

        return Zipper(new_focus, self._breadcrumbs)

    def up(self):
        if not self._breadcrumbs:
            return None

        parent, direction = self._breadcrumbs[-1]

        new_parent = parent.copy()
        new_parent[direction] = self._focus

        return Zipper(
            new_parent,
            self._breadcrumbs[:-1]
        )

    def to_tree(self):
        zipper = self

        while zipper._breadcrumbs:
            zipper = zipper.up()

        return deepcopy(zipper._focus)

    def _move(self, direction):
        child = self._focus[direction]

        if child is None:
            return None

        breadcrumbs = self._breadcrumbs + (
            (self._focus, direction),
        )

        return Zipper(child, breadcrumbs)