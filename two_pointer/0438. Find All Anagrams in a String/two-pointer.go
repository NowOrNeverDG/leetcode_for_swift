package solution

// two-pointer

func findAnagrams(s string, p string) []int {
    if len(s) < len(p) { return nil }

    var cnt [26]int
    for i := 0; i < len(p); i++ {
        cnt[p[i]-'a']++
    }

    var res []int
    lft := 0

    for rgt := 0; rgt < len(s); rgt++ {
        idx := s[rgt] - 'a'
        cnt[idx]--

        for cnt[idx] < 0 {
            fidx := s[lft] - 'a'
            cnt[fidx]++
            lft++
        }

        if len(p) == rgt-lft+1 {
            res = append(res, lft)
        }
    }

    return res
}

// Time Complexity: O(n)
// Space Complexity: O(1)
