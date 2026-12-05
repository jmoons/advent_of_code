# Let's build up an array of arrays
# Each array element corresponds to the coordinates of a tree: [x or column coordinate, y or row coordinate]
# ..X.. => [2,0]
# .X..X => [1,1], [4,1]
# ....X => [4,2]
# So our resulting array of tree coordinates: [ [2,0],[1,1],[4,1],[4,2] ]

# One approach:
# For each tree coordinate, calculate the necessary three remaining coordinates to form a square
# This will need to check for increasingly larger squares
# and check for the calculated coordinates existence in the array of tree coordinates.
# [0,0] => [1,0], [0,1], [1,1]

# Alternate approach:
# For each tree coordinate, grab the coordiante of the 'next' tree
# If the 'next' is in the same row, calculate how far it is from 'current' tree
# Then calculate the coordinates of two trees required to complete the square and check 
# for existance in array of tree coordinates
# If there is no 'next' tree in the row, then move on to the next row

require 'benchmark'

input_file = ARGV[0]

unless input_file
  puts "You must specify an input file"
  exit
end

unless File.exist?( input_file )
  puts "#{input_file} is not a valid file"
  exit
end

TREE_CHARACTER = '#'

tree_coordinates = []
max_x_zero_index = 0
max_y_zero_index = 0

File.foreach(input_file).with_index do | input_file_line, line_index |
  input_file_line.chomp.split('').each_with_index do |input_character, character_index|
    tree_coordinates << [character_index, line_index] if input_character == TREE_CHARACTER
    max_x_zero_index = character_index if max_x_zero_index < character_index
  end

  max_y_zero_index = line_index if max_y_zero_index < line_index
end

# Brute force approach
elapsed_time_1 = Benchmark.realtime do 
  total_tree_square_count = 0
  tree_coordinates.each do | tree_location |
    (1..[max_x_zero_index,max_y_zero_index].max).each do |iteration|

      potential_right = [ (tree_location[0] + iteration), tree_location[1] ]
      potential_down = [ tree_location[0], (tree_location[1] + iteration) ]
      potential_corner = [ (tree_location[0] + iteration), (tree_location[1] + iteration) ]

      total_tree_square_count += 1 if tree_coordinates.member?(potential_right) &&
                      tree_coordinates.member?(potential_down) &&
                      tree_coordinates.member?(potential_corner)
    end
  end
  puts "TotalTreeSquareCount: #{total_tree_square_count}" 
end
puts "Elapsed Time 1: #{elapsed_time_1.round(3)}"

# Alternate, non-brute force approach
elapsed_time_2 = Benchmark.realtime do
  total_tree_square_count = 0
  tree_coordinates.each_with_index do | tree_location, location_index |

    # Get all the trees that are *remaining* in 'this' row
    next_trees_in_row = tree_coordinates[(location_index+1)..].select{|tree| tree[1] == tree_location[1] }

    # Test all the trees in our row, derive the distance of each from our initial tree
    # and check for the existance of the remaining two corners
    next_trees_in_row.each do |potential_right|
      tree_offset = potential_right[0] - tree_location[0]
      potential_down = [ tree_location[0], (tree_location[1] + tree_offset) ]
      potential_corner = [ (tree_location[0] + tree_offset), (tree_location[1] + tree_offset) ]

      total_tree_square_count += 1 if tree_coordinates.member?(potential_down) &&
                                      tree_coordinates.member?(potential_corner)
    end
  end

  puts "TotalTreeSquareCount: #{total_tree_square_count}"
end
puts "Elapsed Time 2: #{elapsed_time_2.round(3)}"