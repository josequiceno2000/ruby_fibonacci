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
