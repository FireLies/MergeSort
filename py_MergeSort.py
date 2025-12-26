def merge_sort(arr: list) -> list:

	if len(arr) <= 1:
		return arr

	mid = len(arr) // 2
	left_half = merge_sort(arr[:mid])
	right_half = merge_sort(arr[mid:])

	return merge(left_half, right_half)


def merge(left, right: list) -> list:

	sorted_list = []
	i = j = 0

	print(f"left_half  : {left}\nright_half : {right}")

	while i < len(left) and j < len(right):
		if left[i] < right[j]:
			sorted_list.append(left[i])
			i += 1
		else:
			sorted_list.append(right[j])
			j += 1

	sorted_list.extend(left[i:])
	sorted_list.extend(right[j:])

	print(f"sorted     : {sorted_list}\n")

	return sorted_list


char = ["...", "..", ".....", ".", "...."]

merging = merge_sort(char)
print(f"Merged list: {merging}")