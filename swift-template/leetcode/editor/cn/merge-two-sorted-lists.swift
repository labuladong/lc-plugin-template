/*
 * @lc app=leetcode.cn id=21 lang=swift
 * @lcpr version=30008
 *
 * [21] 合并两个有序链表
 */

import Common

// @lc code=start
class Solution {
  func mergeTwoLists(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
    // Dummy head node
    let dummy = ListNode(-1)
    var p: ListNode? = dummy
    var p1 = l1
    var p2 = l2

    while p1 != nil && p2 != nil {
      // Compare the p1 and p2 pointers
      // Attach the node with the smaller value to p
      if p1!.val > p2!.val {
        p!.next = p2
        p2 = p2!.next
      } else {
        p!.next = p1
        p1 = p1!.next
      }
      // Advance the p pointer
      p = p!.next
    }

    if p1 != nil {
      p!.next = p1
    }

    if p2 != nil {
      p!.next = p2
    }

    return dummy.next
  }
}
// @lc code=end

@main
struct Main {
  static func main() {
    // your test code here
    let l1 = ListNode.createHead([1, 2, 4])
    let l2 = ListNode.createHead([1, 3, 4])

    let res = Solution().mergeTwoLists(l1, l2)
    ListNode.print(res)
  }
}

/*
// @lcpr case=start
// [1,2,4]\n[1,3,4]\n
// @lcpr case=end

// @lcpr case=start
// []\n[]\n
// @lcpr case=end

// @lcpr case=start
// []\n[0]\n
// @lcpr case=end

 */
