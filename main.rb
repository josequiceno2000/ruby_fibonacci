def fibs(num)
  return [] if num < 1
  return [0] if num == 1
  return [0, 1] if num == 2

  i = 0
  arr = [0, 1]

  (1..(num - 2)).each { |x| arr.push(arr[i] + arr[x]); i += 1 }
  arr
end

def fibs_rec(num)
  return [] if num <= 0
  return [0] if num == 1
  return [0, 1] if num == 2

  arr = fibs_rec(num - 1)
  arr << arr[-1] + arr[-2]

  arr
end

def merge_sort(arr)
  # Base Case: Arrays with 0 or 1 element are already "sorted"
  return arr if arr.length <= 1

  # Divide: Find the midpoint and split the array
  mid = arr.length / 2
  left_half = merge_sort(arr[0...mid])
  right_half = merge_sort(arr[mid..-1])

  # Conquer: Merge the two sorted halves back together
  merge(left_half, right_half)
end

def merge(left, right)
  sorted = []

  # While both arrays have elements, compare the front of each
  until left.empty? || right.empty?
    if left.first <= right.first
      sorted << left.shift
    else
      sorted << right.shift
    end
  end

  # If one array still has elements left, tack them onto the end
  sorted + left + right
end