/// One-pass hash map

func twoSum(nums []int, target int) []int {
    dic := make(map[int]int)

    for i, nums := range nums {
        if n, ok := dic[target-nums]; ok {
            return []int{i, n}
        }
        dic[nums] = i
    }

    return []int{}
}

/// Time Complexity: O(n)
/// Space Complexity: O(n)
