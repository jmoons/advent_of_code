input_file = ARGV[0]

unless input_file
  puts "You must specify an input file"
  exit
end

unless File.exist?( input_file )
  puts "#{input_file} is not a valid file"
  exit
end


NUMBER_OF_MOST_USED_IDS = 3
NUMBER_OF_LEAST_USED_IDS = 3

input_ids = []

File.foreach( input_file ) do | input_file_line |
  input_file_line = input_file_line.chomp

  next if input_file_line.empty?

  input_ids << input_file_line.to_i
end

sorted_ids_increasing_order = input_ids.tally.sort_by{ |_k, v| v }.to_h.keys

max = sorted_ids_increasing_order.reverse[(0...NUMBER_OF_MOST_USED_IDS)].reduce(:*)
min = sorted_ids_increasing_order[(0...NUMBER_OF_LEAST_USED_IDS)].reduce(:*)

puts "Max Output: #{max}"
puts "Min Output: #{min}"

max2 = input_ids.tally.max_by(NUMBER_OF_MOST_USED_IDS) {|_k, v| v}.to_h.keys.reduce(:*)
min2 = input_ids.tally.min_by(NUMBER_OF_LEAST_USED_IDS) {|_k, v| v}.to_h.keys.reduce(:*)

puts "Max2 Output: #{max2}"
puts "Min2 Output: #{min2}"
