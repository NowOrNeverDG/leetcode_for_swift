/// One-pass hash map

class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var dic: [Int: Int] = [:]
        for i in 0..<nums.count {
            if let n = dic[target-nums[i]] {
                return [i, n]
            }
            dic[nums[i]] = i
        }
        return []
    }
}

/// Time Complexity: O(n)
/// Space Complexity: O(n)
