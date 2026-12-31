package solution

// DP

func maxSubArray(nums []int) int {
	cur := nums[0]
	res := nums[0]

	for i := 1; i < len(nums); i++ {
		cur = max(cur+nums[i], nums[i])
		res = max(cur, res)
	}
	return res
}

// Time Complexity: O(n)
// Space Complexity: O(1)
