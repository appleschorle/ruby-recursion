# frozen_string_literal: true

require './lib/merge_sort'

describe MyMergeSort do
  describe '#sort' do
    it 'sorts an empty array' do
      original_array = []
      sorted_array = MyMergeSort.sort(original_array)

      expect(sorted_array).to eql([])
    end

    it 'sorts a single array' do
      original_array = [73]
      sorted_array = MyMergeSort.sort(original_array)

      expect(sorted_array).to eql(sorted_array)
    end

    it 'sorts an already sorted array' do
      original_array = [1, 2, 3, 4, 5]
      sorted_array = MyMergeSort.sort(original_array)

      expect(sorted_array).to eql([1, 2, 3, 4, 5])
    end

    it 'sorts an unsorted array' do
      original_array = [3, 2, 1, 13, 8, 5, 0, 1]
      sorted_array = MyMergeSort.sort(original_array)

      expect(sorted_array).to eql([0, 1, 1, 2, 3, 5, 8, 13])
    end

    it 'sorts larger numbers' do
      original_array = [105, 79, 100, 110]
      sorted_array = MyMergeSort.sort(original_array)

      expect(sorted_array).to eql([79, 100, 105, 110])
    end
  end
end
