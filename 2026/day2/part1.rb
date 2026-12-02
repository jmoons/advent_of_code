# 1
# 2
# 3
# 4
# 5
# 6

# Use a 1-index rather than 0-index
# If end greater than start, subtract start from end
# If end less than or equal to start, then ((max - start) + end)

# Create a hash mapping letter to integer value of position

input_file = ARGV[0]

unless input_file
  puts "You must specify an input file"
  exit
end

unless File.exist?( input_file )
  puts "#{input_file} is not a valid file"
  exit
end

COLOR_TO_NUMERIC_VALUE_DICTIONARY = {
  "r" => 1,
  "o" => 2,
  "y" => 3,
  "g" => 4,
  "b" => 5,
  "v" => 6
}

INITIAL_POSITION = "r"
MAXIMUM_DISTANCE = COLOR_TO_NUMERIC_VALUE_DICTIONARY.values.max

starting_position_numeric = COLOR_TO_NUMERIC_VALUE_DICTIONARY[INITIAL_POSITION]
total_travel_distance = 0

File.foreach( input_file ) do | input_file_line |
  input_file_line.chomp.each_char do |next_position_color|

    # Look up the numeric value of the next position
    next_position_numeric = COLOR_TO_NUMERIC_VALUE_DICTIONARY[next_position_color.downcase]

    if next_position_numeric > starting_position_numeric
      total_travel_distance += (next_position_numeric - starting_position_numeric)
    else
      total_travel_distance += ((MAXIMUM_DISTANCE - starting_position_numeric) + next_position_numeric)
    end

    # Update to our new starting position for the next cycle
    starting_position_numeric = next_position_numeric
  end
end

puts "Total Travel Distance: #{total_travel_distance}"