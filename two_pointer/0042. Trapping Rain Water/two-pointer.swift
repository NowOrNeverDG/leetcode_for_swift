/// two-pointer

class Solution {
    func trap(_ height: [Int]) -> Int {
        var lft = 0
        var rgt = height.count - 1
        var lftMax = 0
        var rgtMax = 0
        var res = 0

        while (lft < rgt) {
            lftMax = max(lftMax, height[lft])
            rgtMax = max(rgtMax, height[rgt])

            if lftMax < rgtMax {
                res += lftMax - height[lft]
                lft += 1
            } else {
                res += rgtMax - height[rgt]
                rgt -= 1
            }
        }

        return res
    }
}
/// Time Complexity: O(n)
/// Space Complexity: O(1)
