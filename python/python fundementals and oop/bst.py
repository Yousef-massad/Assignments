class bst_node:
    def __init__(self,value):
        self.value = value
        self.right = None
        self.left = None
class bst:
    def __init__(self):
        self.root = None

    def contains(self,value):
        if self.root == root:
            return False
        curr = self.root
        while curr:
            if curr.value == value:
                return True
            elif value < curr.value:
                curr = curr.left
            elif value > curr.value:
                curr = curr.right
        return False

    def mini(self):
        if self.root == root:
            return False
        curr = self.root
        while curr.left:
            curr = curr.left
        return curr

    def maxi(self):
        if self.root == root:
            return False
        curr = self.root
        while curr.right:
            curr = curr.right
        return curr

    def Size(self,current):
        if current is None:
            return 0
        left_size = Size(current.left)
        right_size = Size(current.right)

        return 1 + left_size + right_size