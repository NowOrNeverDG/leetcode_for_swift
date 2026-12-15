package solution

// Hash set

func longestConsecutive(nums []int) int {
	numsSet := make(map[int]struct{}, len(nums))

	for _, num := range nums {
		numsSet[num] = struct{}{}
	}

	longest := 0
	for num := range numsSet {
		if _, exists := numsSet[num-1]; !exists {
			currNum := num
			currStreak := 1

			for {
				if _, nextExists := numsSet[currNum+1]; !nextExists {
					break
				}

				currNum++
				currStreak++
			}

			if currStreak > longest {
				longest = currStreak
			}
		}
	}

	return longest
}

// Time Complexity: O(n)
// Space Complexity: O(n)
