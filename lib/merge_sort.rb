module MyMergeSort
  def self.sort(array)
    return array if array.length < 2

    mid = array.length / 2
    left_array = array[0...mid]
    right_array = array[mid..]

    left_array = sort(left_array)
    right_array = sort(right_array)

    left_index = 0
    right_index = 0
    sorted_array = []
    loop do
      left_empty = left_index >= left_array.length
      right_empty = right_index >= right_array.length

      return sorted_array if left_empty && right_empty

      left = left_array[left_index] unless left_empty
      right = right_array[right_index] unless right_empty

      if right_empty
        left_index += 1
        sorted_array << left
        next
      end

      if left_empty
        right_index += 1
        sorted_array << right
        next
      end

      if left <= right
        left_index += 1
        sorted_array << left
      else
        right_index += 1
        sorted_array << right
      end
    end
  end
end
