package solution

// two-pointer

func lengthOfLongestSubstring(s string) int {
    fst := 0
    lst := 0
    res := 0
    runes := []rune(s)
    dic := make(map[rune]int)
    n := len(runes)

    for lst < n {
        ch := runes[lst]
        dic[ch]++

        for dic[ch] > 1 {
            dic[runes[fst]]--
            fst++
        }

        res = max(res, lst-fst+1)
        lst++
    }
    return res
}

// Time Complexity: O(n)
// Space Complexity: O(n)
