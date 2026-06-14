// swift-tools-version:6.3

import Foundation
import PackageDescription

// This Package.swift automatically scans every .swift solution file under
// leetcode/editor/cn and leetcode/editor/en and generates one executable target
// for each (similar to CMake's auto-collection in the C++ template), so you don't
// need to edit this file when adding new problems. Target names look like
// cn_merge_two_sorted_lists (hyphens become underscores, prefixed with the
// directory name, so problems with the same name under cn and en don't collide).
//
// Shared code (ListNode/TreeNode) lives in leetcode/editor/common and is compiled
// into the Common library that every problem can import. The swift-algorithms,
// swift-collections, and swift-numerics libraries can also be imported on demand
// in any solution file.

let editorRoot = "leetcode/editor"
let fileManager = FileManager.default
let swiftPackages: [Target.Dependency] = [
  .product(name: "Algorithms", package: "swift-algorithms"),
  .product(name: "Collections", package: "swift-collections"),
  .product(name: "Numerics", package: "swift-numerics"),
]
let sharedDependencies: [Target.Dependency] = ["Common"] + swiftPackages
func problemTargets() -> [Target] {
  var targets: [Target] = []
  for sub in ["cn", "en"] {
    let dir = "\(editorRoot)/\(sub)"
    guard let entries = try? fileManager.contentsOfDirectory(atPath: dir) else {
      continue
    }
    let swiftFiles = entries.filter { $0.hasSuffix(".swift") }.sorted()
    for file in swiftFiles {
      let base = (file as NSString).deletingPathExtension
      // Replace both "-" and "." with "_". File names like "2.add-two-numbers"
      // would otherwise yield a target name containing a dot
      // (e.g. cn_2.add_two_numbers), which breaks `swift run` on Windows: the
      // dot is mistaken for a file extension, so the ".exe" suffix is not
      // appended and the executable cannot be found.
      let safe =
        base
        .replacingOccurrences(of: "-", with: "_")
        .replacingOccurrences(of: ".", with: "_")
      let targetName = "\(sub)_\(safe)"
      // Exclude the other files in the same directory to avoid "unhandled file"
      // warnings; each target compiles only its own single file.
      let others = swiftFiles.filter { $0 != file }
      targets.append(
        .executableTarget(
          name: targetName,
          dependencies: sharedDependencies,
          path: dir,
          exclude: others,
          sources: [file]
        )
      )
    }
  }
  return targets
}
let package = Package(
  name: "swift-template",
  dependencies: [
    .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.0.0"),
    .package(url: "https://github.com/apple/swift-collections.git", from: "1.0.0"),
    .package(url: "https://github.com/apple/swift-numerics.git", from: "1.0.0"),
  ],
  targets: [
    .target(
      name: "Common",
      dependencies: swiftPackages,
      path: "\(editorRoot)/common"
    )
  ] + problemTargets()
)
