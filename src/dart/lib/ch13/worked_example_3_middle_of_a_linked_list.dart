// Worked example 3: middle of a linked list (fast/slow)
// Source: book/part-iv/13-two-pointers.md

class Node {
  final int value;
  Node? next;
  Node(this.value, [this.next]);
}

Node? middleNode(Node? head) {
  var slow = head;
  var fast = head;
  while (fast != null && fast.next != null) {
    slow = slow!.next;
    fast = fast.next!.next;
  }
  return slow; // for even length, the second of the two middles
}
