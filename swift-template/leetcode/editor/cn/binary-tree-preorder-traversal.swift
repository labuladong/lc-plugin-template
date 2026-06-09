//leetcode submit region begin(Prohibit modification and deletion)
/**
 * Definition for a binary tree node.
 * public class TreeNode {
 *     public var val: Int
 *     public var left: TreeNode?
 *     public var right: TreeNode?
 *     public init() { self.val = 0; self.left = nil; self.right = nil; }
 *     public init(_ val: Int) { self.val = val; self.left = nil; self.right = nil; }
 *     public init(_ val: Int, _ left: TreeNode?, _ right: TreeNode?) {
 *         self.val = val
 *         self.left = left
 *         self.right = right
 *     }
 * }
 */
import Common

//leetcode submit region end(Prohibit modification and deletion)
class Solution {
  var res: [Int] = []

  // Return the preorder traversal result
  func preorderTraversal(_ root: TreeNode?) -> [Int] {
    res = []
    traverse(root)
    return res
  }

  // Binary tree traversal function
  func traverse(_ root: TreeNode?) {
    guard let root else {
      return
    }
    // Preorder position
    res.append(root.val)
    traverse(root.left)
    traverse(root.right)
  }
}
//leetcode submit region end(Prohibit modification and deletion)

@main
struct Main {
  static func main() {
    // your test code here
    let root = TreeNode.createRoot([1, 2, 3, 4, 5, nil, 8, nil, nil, 6, 7, 9])
    let result = Solution().preorderTraversal(root)
    print(result)
  }
}
