/// Prefix sum

class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {
        var minPresum = 0
        var sum = 0
        var res = Int.min

        for ele in nums {
            sum += ele
            res = max(res, sum - minPresum)
            minPresum = min(sum, minPresum)
        }
        return res
    }
}

/// Time Complexity: O(n)
/// Space Complexity: O(1)
