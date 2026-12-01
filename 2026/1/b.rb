class IDList
  def initialize
    @ids = File.readlines('input').map(&:to_i)
  end

  def multiply_least_popular(num_most_popular)
    count_hash = Hash.new(0)
    @ids.each { |id| count_hash[id] += 1 }
    count_hash.delete(0)
    count_hash.max(3) { |a, b| b[1] <=> a[1] }.to_h.keys.inject(:*)
  end
end

puts IDList.new.multiply_least_popular(3)
