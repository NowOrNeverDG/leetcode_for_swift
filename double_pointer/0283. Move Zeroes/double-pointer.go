package solution

//double-pointers

func moveZeroes(nums []int) {
	slow := 0

	for fast := range nums {
		if nums[fast] != 0 {
			nums[fast], nums[slow] = nums[slow], nums[fast]
			slow++
		}
	}
}

// Time Complexity: O(n)
// Space Complexity: O(1)
