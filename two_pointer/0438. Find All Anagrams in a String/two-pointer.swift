///two-pointer

class Solution {
    func findAnagrams(_ s: String, _ p: String) -> [Int] {
        let base = Int(UInt8(ascii: "a"))
        let sBytes = Array(s.utf8.map{ Int($0) - base })
        let pBytes = Array(p.utf8.map{ Int($0) - base })
        guard sBytes.count >= pBytes.count else { return []}
        
        var cnt = Array(repeating: 0, count: 26)
        for c in pBytes {
            cnt[c] += 1
        }
        
        var res:[Int] = []
        var lft = 0
        var rgt = 0

        while(rgt < sBytes.count) {
            let idx = sBytes[rgt]
            cnt[idx] -= 1

            while cnt[idx] < 0 {
                let fIdx = sBytes[lft]
                cnt[fIdx] += 1
                lft += 1
            }

            if pBytes.count == rgt - lft + 1 {
                res.append(lft)
            }
            rgt += 1
        }
        return res
    }
}

/// Time Complexity: O(n)
/// Space Complexity: O(n)
