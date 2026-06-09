import Collections

// Definition for a binary tree node.
public class TreeNode {
  public var val: Int
  public var left: TreeNode?
  public var right: TreeNode?

  public init() {
    self.val = 0
    self.left = nil
    self.right = nil
  }

  public init(_ val: Int) {
    self.val = val
    self.left = nil
    self.right = nil
  }

  public init(_ val: Int, _ left: TreeNode?, _ right: TreeNode?) {
    self.val = val
    self.left = left
    self.right = right
  }

  // Build a binary tree from LeetCode's level-order serialization and return the root node
  // nil in the array represents an empty node
  public static func createRoot(_ nums: [Int?]) -> TreeNode? {
    guard !nums.isEmpty, let first = nums[0] else {
      return nil
    }
    let root = TreeNode(first)
    var queue = Deque([root])
    var i = 1
    while i < nums.count {
      let node = queue.removeFirst()
      if i < nums.count, let v = nums[i] {
        node.left = TreeNode(v)
        queue.append(node.left!)
      }
      i += 1
      if i < nums.count, let v = nums[i] {
        node.right = TreeNode(v)
        queue.append(node.right!)
      }
      i += 1
    }
    return root
  }

  // Print the entire binary tree
  public static func print(_ root: TreeNode?) {
    let h = height(root)
    if h == 0 {
      Swift.print("")
      return
    }
    // Scale horizontally by the widest node value so multi-digit numbers display fully
    let unit = maxWidth(root)
    let rows = h * 2 - 1
    let cols = ((1 << h) - 1) * unit  // (2^h - 1) * unit
    var mat = Array(repeating: Array(repeating: Character(" "), count: cols), count: rows)
    fillTree(root, 0, 0, cols - 1, h, &mat)
    for row in mat {
      Swift.print(String(row))
    }
  }

  // Compute the height of the tree
  private static func height(_ node: TreeNode?) -> Int {
    guard let node = node else { return 0 }
    return max(height(node.left), height(node.right)) + 1
  }

  // Compute the maximum character width of any node value (at least 1)
  private static func maxWidth(_ node: TreeNode?) -> Int {
    guard let node = node else { return 1 }
    return max("\(node.val)".count, max(maxWidth(node.left), maxWidth(node.right)))
  }

  // Recursively fill the character matrix
  // level: the layer of the current node (root layer is 0)
  // left, right: the left/right boundaries of the current region
  // totalHeight: the total height of the tree
  private static func fillTree(
    _ node: TreeNode?, _ level: Int, _ left: Int, _ right: Int,
    _ totalHeight: Int, _ mat: inout [[Character]]
  ) {
    guard let node = node else { return }
    let mid = (left + right) / 2
    let valStr = Array("\(node.val)")
    let offset = (valStr.count - 1) / 2  // Offset so the number is centered
    var i = 0
    while i < valStr.count && (mid - offset + i) < mat[level * 2].count {
      let col = mid - offset + i
      if col >= 0 {
        mat[level * 2][col] = valStr[i]
      }
      i += 1
    }
    // If we've reached the leaf layer, no branches need to be drawn
    if level == totalHeight - 1 {
      return
    }
    // Draw the left branch
    if node.left != nil {
      let branchPos = (left + mid) / 2
      mat[level * 2 + 1][branchPos] = "/"
      fillTree(node.left, level + 1, left, mid - 1, totalHeight, &mat)
    }
    // Draw the right branch
    if node.right != nil {
      let branchPos = (mid + 1 + right) / 2
      mat[level * 2 + 1][branchPos] = "\\"
      fillTree(node.right, level + 1, mid + 1, right, totalHeight, &mat)
    }
  }
}
