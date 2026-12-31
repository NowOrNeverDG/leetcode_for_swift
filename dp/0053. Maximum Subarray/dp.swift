/// DP

class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {
        var cur = nums[0]
        var res = nums[0]

        for i in 1..<nums.count {
            cur = max(cur + nums[i], nums[i])
            res = max(cur, res)
        }
        return res
    }
}

/// Time Complexity: O(n)
/// Space Complexity: O(1)
