function Get-SplitArr {
    param([object[]]$list)

    if ($list.count -le 1) {
        return @($list)
    }

    # Slice the input array into two part (left & right)
    $mid = [math]::Floor($list.Count / 2)
    
    $left_half = Get-SplitArr $list[0..($mid - 1)]
    $right_half = Get-SplitArr $list[$mid..($list.Count - 1)]

    return (Get-MergedArr $left_half $right_half)
}


function Get-MergedArr {
    param([object[]]$left, [object[]]$right)

    # Assign sorted array size to fit the input array
    # The size of sorted array = input array (left + right)
    $sorted_arr = New-Object object[] ($left.Count + $right.Count)

    $i = $j = $k = 0

    # Compare elements inside the array
    # If a < b then add a to sorted array
    while ($i -lt $left.Count -and $j -lt $right.Count) {
        if ($left[$i] -le $right[$j]) {
            $sorted_arr[$k++] = $left[$i++]
        } else {
            $sorted_arr[$k++] = $right[$j++]
        }
    }

    # Adding the remaining elements to the sorted array
    while ($i -lt $left.Count) {
        $sorted_arr[$k++] = $left[$i++]
    }
    
    while ($j -lt $right.Count) {
        $sorted_arr[$k++] = $right[$j++]
    }

    return @($sorted_arr)
}


$arr_num = 3, 4, 1, 5, 2
$arr_str = "b", "c", "d", "a"
$arr_unique = "...", ".", "..", "...."

Get-SplitArr $arr_unique