// Worked example 3: middle of a linked list (fast/slow)
// Source: book/part-iv/13-two-pointers.md

final class Node {
    let value: Int
    var next: Node?
    init(_ value: Int, _ next: Node? = nil) { self.value = value; self.next = next }
}

func middleNode(_ head: Node?) -> Node? {
    var slow = head
    var fast = head
    while let f = fast, let afterF = f.next {
        slow = slow?.next
        fast = afterF.next
    }
    return slow // for even length, the second of the two middles
}
