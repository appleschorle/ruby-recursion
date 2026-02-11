# frozen_string_literal: true

require './lib/fib'

describe MyFib do
  describe '#fibs' do
    it 'works for n = 0' do
      my_fib = MyFib.new.fibs(0)
      expect(my_fib).to eql([])
    end

    it 'works for n = 1' do
      my_fib = MyFib.new.fibs(1)
      expect(my_fib).to eql([0])
    end

    it 'works for n = 2' do
      my_fib = MyFib.new.fibs(2)
      expect(my_fib).to eql([0, 1])
    end

    it 'works for n = 8' do
      my_fib = MyFib.new.fibs(8)
      expect(my_fib).to eql([0, 1, 1, 2, 3, 5, 8, 13])
    end
  end

  describe '#fibs_rec' do
    it 'works for n = 0' do
      my_fib = MyFib.new.fibs_rec(0)
      expect(my_fib).to eql([])
    end

    it 'works for n = 1' do
      my_fib = MyFib.new.fibs_rec(1)
      expect(my_fib).to eql([0])
    end

    it 'works for n = 2' do
      my_fib = MyFib.new.fibs_rec(2)
      expect(my_fib).to eql([0, 1])
    end

    it 'works for n = 8' do
      my_fib = MyFib.new.fibs_rec(8)
      expect(my_fib).to eql([0, 1, 1, 2, 3, 5, 8, 13])
    end
  end
end
