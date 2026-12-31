/// Greedy

class Solution {
    func merge(_ intervals: [[Int]]) -> [[Int]] {
        let arr = intervals.sorted { $0[0] < $1[0] }
        guard let first = arr.first else { return [] }

        var merge: [[Int]] = [first]

        for i in 1..<arr.count {
            let lstIdx = merge.count - 1

            if merge[lstIdx][1] >= arr[i][0] {
                merge[lstIdx][1] = max(merge[lstIdx][1], arr[i][1])
            } else {
                merge.append(arr[i])
            }
        }
        return merge
    }
}

/// Time Complexity: O(n log n)
/// Space Complexity: O(n)
