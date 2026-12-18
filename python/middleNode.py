def middle_node():
    fast = self.head
    slow = self.head
    while fast.next and fast:
        fast = fast.next.next
        slow = slow.next
    return slow

1-> 2 ->3 ->4 -> None
1-> 2-> 3-> 4-> 5-> None

def middle_node_length():
    current = self.head
    count = 0
    while current:
        current = current.next
        count += 1
    current = self.head
    count = count//2
    for i in range(count):
        current = current.next
    return current

temp-> 1-> 2-> 3-> 4-> 5-> 6-> 7-> 8-> None
n = 3
f = 4

def delete_n_node_pointers(n):
    temp = self.add_to_start(Node(0))
    fast = temp
    slow = temp
    for i in range(n):
        fast = fast.next
    while fast.next:
        slow = slow.next
        fast = fast.next
    slow.next = slow.next.next
    return self


def delete_n_node(n):
    current = self.head
    count = 0
    while current:
        current = current.next
        count +=1
    index = count - n
    current = self.head
    for i in range(index-1):
        current = current.next
    current.next = current.next.next
    return self