package solution

// Prefix sum

import "math"

func maxSubArray(nums []int) int {
	minPreSum := 0
	sum := 0
	res := math.MinInt

	for i := 0; i < len(nums); i++ {
		sum += nums[i]
		res = max(res, sum-minPreSum)
		minPreSum = min(sum, minPreSum)
	}
	return res
}

// Time Complexity: O(n)
// Space Complexity: O(1)
