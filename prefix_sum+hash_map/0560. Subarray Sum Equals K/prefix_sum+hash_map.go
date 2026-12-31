package solution

// Prefix sum + hash map

func subarraySum(nums []int, k int) int {
	dic := make(map[int]int)
	dic[0] = 1

	res := 0
	sum := 0

	for i := 0; i < len(nums); i++ {
		sum += nums[i]
		target := sum - k
		res += dic[target]
		dic[sum] += 1
	}
	return res
}

// Time Complexity: O(n)
// Space Complexity: O(n)
