/// sorting + double pointer

class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        let nums = nums.sorted()
        var res:[[Int]] = []
        for i in 0..<nums.count {
            if i > 0 && nums[i] == nums[i-1] { continue }
            var fst = i + 1
            var lst = nums.count - 1
            while (fst < lst) {
                let ret = nums[fst] + nums[lst] + nums[i]
                if ret == 0 {
                    res.append([nums[i], nums[fst], nums[lst]])
                    fst += 1
                    lst -= 1
                    while fst < lst && nums[fst] == nums[fst-1] { fst += 1}
                    while fst < lst && nums[lst] == nums[lst+1] { lst -= 1}
                } else if ret < 0 {
                    fst += 1
                } else {
                    lst -= 1
                }
            }
        }
        return res
    }
}

/// Time Complexity: O(n^2)
/// Space Complexity: O(n)
