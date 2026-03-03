def fibs(num)
  return [] if num < 1
  return [0] if num == 1
  return [0, 1] if num == 2

  i = 0
  arr = [0, 1]

  (1..(num - 2)).each { |x| arr.push(arr[i] + arr[x]); i += 1 }
  arr
end