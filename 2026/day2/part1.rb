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

MAXIMUM_DISTANCE_ORDER = ["r", "v", "b", "g", "y", "o"]

part_1_travel_distance = 0
part_2_travel_distance = 0

def calculate_distance_for_route(route)

  starting_position_numeric = COLOR_TO_NUMERIC_VALUE_DICTIONARY[INITIAL_POSITION]
  total_travel_distance = 0

  route.each do |next_position_color|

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

  total_travel_distance

end

File.foreach( input_file ) do | input_file_line |

  # Get the route from the input file
  input_file_line = input_file_line.chomp.split('')
  next unless input_file_line.length > 0

  part_1_travel_distance = calculate_distance_for_route(input_file_line)

  # Get a tally of each character's presence in the line for part 2
  tallied_colors = input_file_line.tally

  maximum_distance_route = []
  MAXIMUM_DISTANCE_ORDER.each do |segment|
    
    # Skip this segment if our tally does not contain this particular letter
    next unless tallied_colors.key?(segment)
    # Add the tally count number of segments to our route
    maximum_distance_route.concat(Array.new(tallied_colors[segment], segment))
  end

  part_2_travel_distance = calculate_distance_for_route(maximum_distance_route)

end

puts "Part 1 Total Travel Distance: #{part_1_travel_distance}"
puts "Part 2 Total Travel Distance: #{part_2_travel_distance}"