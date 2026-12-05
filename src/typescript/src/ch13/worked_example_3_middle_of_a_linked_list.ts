// Worked example 3: middle of a linked list (fast/slow)
// Source: book/part-iv/13-two-pointers.md

// Named ListNode because `Node` clashes with the DOM's global Node type.
class ListNode {
  constructor(public value: number, public next: ListNode | null = null) {}
}

function middleNode(head: ListNode | null): ListNode | null {
  let slow = head;
  let fast = head;
  while (fast !== null && fast.next !== null) {
    slow = slow!.next;
    fast = fast.next.next;
  }
  return slow; // for even length, the second of the two middles
}

export {};
