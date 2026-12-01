input_file = ARGV[0]

unless input_file
  puts "You must specify an input file"
  exit
end

unless File.exist?( input_file )
  puts "#{input_file} is not a valid file"
  exit
end

input_ids = []

File.foreach( input_file ) do | input_file_line |
  input_file_line = input_file_line.chomp

  next if input_file_line.empty?

  input_ids << input_file_line.to_i
end

sorted = input_ids.tally.sort_by{ |_k, v| v }

max = sorted.pop(3)
min = sorted.shift(3)

max_output = max[0][0] * max[1][0] * max[2][0]
min_output = min[0][0] * min[1][0] * min[2][0]

puts "Max Output: #{max_output}"
puts "Min Output: #{min_output}"