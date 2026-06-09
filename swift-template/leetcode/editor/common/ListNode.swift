// Definition for singly-linked list.
public class ListNode {
  public var val: Int
  public var next: ListNode?

  public init() {
    self.val = 0
    self.next = nil
  }

  public init(_ val: Int) {
    self.val = val
    self.next = nil
  }

  public init(_ val: Int, _ next: ListNode?) {
    self.val = val
    self.next = next
  }

  // Build a linked list from an array and return the head node
  public static func createHead(_ nums: [Int]) -> ListNode? {
    guard !nums.isEmpty else {
      return nil
    }
    let head = ListNode(nums[0])
    var cur = head
    for num in nums.dropFirst() {
      cur.next = ListNode(num)
      cur = cur.next!
    }
    return head
  }

  // Print the linked list
  public static func print(_ head: ListNode?) {
    var p = head
    var s = ""
    while let node = p {
      s += "\(node.val)"
      s += node.next != nil ? "->" : ""
      p = node.next
    }
    Swift.print(s)
  }
}
