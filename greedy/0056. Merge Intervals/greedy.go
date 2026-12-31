package solution

// Greedy

import "sort"

func merge(intervals [][]int) [][]int {
	if len(intervals) == 0 {
		return nil
	}

	sort.Slice(intervals, func(i, j int) bool {
		return intervals[i][0] < intervals[j][0]
	})

	merge := [][]int{intervals[0]}
	for i := 1; i < len(intervals); i++ {
		lstIdx := len(merge) - 1

		if merge[lstIdx][1] >= intervals[i][0] {
			merge[lstIdx][1] = max(intervals[i][1], merge[lstIdx][1])
		} else {
			merge = append(merge, intervals[i])
		}
	}
	return merge
}

// Time Complexity: O(n log n)
// Space Complexity: O(n)
