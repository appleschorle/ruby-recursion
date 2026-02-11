# frozen_string_literal: true

module MyFib
  def self.fibs(n)
    return [] if n.zero?
    return [0] if n == 1
    return [0, 1] if n == 2

    fib = [0, 1]

    (n - 2).times { fib << fib[-2] + fib[-1] }

    fib
  end

  def self.fibs_rec(n)
    return [] if n.zero?
    return [0] if n == 1
    return [0, 1] if n == 2

    fib = fibs_rec(n - 1)

    fib << fib[-2] + fib[-1]
  end
end
