/// Hash set

class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        guard nums.count > 0 else { return 0 }
        var res = 0
        let setNums = Set(nums)

        for i in setNums {
            if !setNums.contains(i-1) {
                var currNum = i
                var currStreak = 1

                while setNums.contains(currNum + 1) {
                    currNum = currNum + 1
                    currStreak = currStreak + 1
                }

                res = max(currStreak, res)
            }
        }
        return res
    }
}

/// Time Complexity: O(n)
/// Space Complexity: O(n)
