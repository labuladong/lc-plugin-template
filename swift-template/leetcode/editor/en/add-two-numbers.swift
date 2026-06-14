/*
 * @lc app=leetcode id=2 lang=swift
 * @lcpr version=30008
 *
 * [2] Add Two Numbers
 */


import Common

// @lc code=start
class Solution {
  func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
    var carry = 0
    let dummy = ListNode(0)
    var current: ListNode? = dummy
    var p1 = l1
    var p2 = l2

    while p1 != nil || p2 != nil {
      let x = p1?.val ?? 0
      let y = p2?.val ?? 0
      let sum = x + y + carry
      carry = sum / 10
      current!.next = ListNode(sum % 10)
      current = current!.next
      p1 = p1?.next
      p2 = p2?.next
    }

    if carry > 0 {
      current!.next = ListNode(carry)
    }

    return dummy.next
  }
}
// @lc code=end

@main
struct Main {
  static func main() {
    // your test code here
    let result = Solution().addTwoNumbers(
      ListNode.createHead([2, 4, 3]),
      ListNode.createHead([5, 6, 4])
    )
    ListNode.print(result)
  }
}

/*
// @lcpr case=start
// [2,4,3]\n[5,6,4]\n
// @lcpr case=end

// @lcpr case=start
// [0]\n[0]\n
// @lcpr case=end

// @lcpr case=start
// [9,9,9,9,9,9,9]\n[9,9,9,9]\n
// @lcpr case=end

*/
