/// Prefix sum + hash map

class Solution {
    func subarraySum(_ nums: [Int], _ k: Int) -> Int {
        var preSum: [Int: Int] = [0: 1]
        var sum = 0
        var res = 0

        for ele in nums {
           sum += ele
           let target = sum - k
           res += preSum[target, default: 0]
           preSum[sum, default: 0] += 1
        }
        return res
    }
}

/// Time Complexity: O(n)
/// Space Complexity: O(n)
