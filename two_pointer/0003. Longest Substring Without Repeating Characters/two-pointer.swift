///two-pointer

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var lft = 0
        var rgt = 0
        let sArr = Array(s)
        var dic:[Character: Int] = [:]
        var res = 0

        while(rgt < sArr.count) {
            let char = sArr[rgt]
            dic[char, default: 0] += 1

            while(dic[char, default: 0] > 1) {
                dic[sArr[lft], default: 0] -= 1
                lft += 1
            }

            res = max(res, rgt-lft+1)
            rgt += 1
        }
        return res
    }
}

/// Time Complexity: O(n)
/// Space Complexity: O(n)
