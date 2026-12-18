package solution

// two-pointer

func trap(height []int) int {
	lft := 0
	rgt := len(height) - 1
	lftMax := 0
	rgtMax := 0
	res := 0

	for lft < rgt {

		lftMax = max(lftMax, height[lft])
		rgtMax = max(rgtMax, height[rgt])

		if lftMax < rgtMax {
			res = res + lftMax - height[lft]
			lft++
		} else {
			res = res + rgtMax - height[rgt]
			rgt--
		}
	}
	return res
}

// Time Complexity: O(n)
// Space Complexity: O(1)
