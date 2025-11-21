import sympy as sp
import numpy as np
import re

scale_factor = 30

def read_circles_from_file(filename: str):
    """Reads circle data from a file and returns a numpy array."""
    circles = []
    with open(filename, "r") as file:
        for line in file:
            x, y, r = map(float, line.strip().split())
            circles.append((x, y, r))
    return np.array(circles)

# Read circles from input_map.txt
circles = read_circles_from_file("input_map.txt")

def read_board_size(filename: str):
    """Reads the board size (width, height) from a file."""
    with open(filename, "r") as file:
        size_content = file.readline().strip().split(' ')
        board_width = int(size_content[0])
        board_height = int(size_content[1])
    return board_width, board_height

def preprocess_function_string(function_str: str) -> str:
    """Preprocesses the function string to explicitly add multiplication symbols where needed."""
    # Insert '*' between a number and a variable (e.g., '2x' becomes '2*x')
    function_str = re.sub(r'(\d)([a-zA-Z])', r'\1*\2', function_str)
    # Replace 'e^...' with 'exp(...)', supporting cases with or without brackets
    function_str = re.sub(r'e\^(\{)?(\w+)(?(1)\})', r'exp(\2)', function_str)
    # Replace '^' with '**' for power operations
    function_str = function_str.replace('^', '**')
    return function_str

def is_valid_function(function_str: str) -> bool:
    """Checks if the provided string is a valid mathematical function."""
    try:
        function_str = preprocess_function_string(function_str)
        sp.sympify(function_str.replace('^', '**'))
        return True
    except (sp.SympifyError, SyntaxError):
        return False

def is_point_in_any_circle(x, y, circles):
    """Checks if a point (x, y) lies inside any of the given circles."""
    for circle in circles:
        x_center, y_center, radius = circle
        if (x - x_center) ** 2 + (y - y_center) ** 2 <= radius ** 2:
            return True
    return False

def is_outside_the_board(x, y, board_width, board_height, origin_coordinates):
    """Checks if a point (x, y) is outside the board defined by its width and height, relative to the origin."""
    origin_x, origin_y = origin_coordinates
    left_border = origin_x - board_width // 2
    right_border = origin_x + board_width // 2
    upper_border = origin_y - board_height // 2
    down_border = origin_y + board_height // 2
    return (x < left_border or 
            x > right_border or  
            y < upper_border or 
            y > down_border)

def get_function_points(function_str: str, current_char : np.ndarray, board_size: tuple, origin_coordinates: tuple):
    """Computes the points (x, f(x)) for a valid function string in the range of -50 to 50."""
    if not is_valid_function(function_str):
        return False, -1

    x = sp.Symbol('x')
    function_str = preprocess_function_string(function_str)
    function_expr = sp.sympify(function_str.replace('^', '**'))
    func = sp.lambdify(x, function_expr, "numpy")

    all_points = []
    
    x_values = np.arange(0, 100.0, 0.1)
    f_values = calculate_function_values(func, x_values)

    # Generate points from x_values and f_values
    points = generate_scaled_points(x_values, f_values, scale_factor, circles, current_char, board_size, origin_coordinates)
    all_points += points.tolist()[::-1]
    
    x_values = np.arange(0, -100.0, -0.1)
    f_values = calculate_function_values(func, x_values)

    # Generate points from x_values and f_values
    points = generate_scaled_points(x_values, f_values, scale_factor, circles, current_char, board_size, origin_coordinates)
    all_points += points.tolist()
    all_points = np.array(all_points)
    if len(all_points) == 0:
        print("No valid points could be computed.")
        return False, -1

    return True, all_points

def calculate_function_values(func, x_values):
    """Calculates the function values for a given array of x values."""
    return np.array([func(value + 0.01) if np.abs(func(value + 0.01)) <= 1e10 else np.nan for value in x_values])

def generate_scaled_points(x_values, f_values, scale_factor, circles, current_char, board_size, origin_coordinates):
    """Generates scaled points using numpy and skips points that are outside the board or inside a circle."""
    points = []
    board_width, board_height = board_size

    for i in range(len(x_values)):
        if not np.isnan(f_values[i]):
            x = x_values[i] * scale_factor + current_char[0]
            y = -f_values[i] * scale_factor + current_char[1]

            x = round(x, 2)
            y = round(y, 2)

            # Check if the point lies within any of the given circles or outside the board
            if is_outside_the_board(x, y, board_width, board_height, origin_coordinates):
                continue
            points.append([x, y])
    return np.array(points)

def print_function_points_to_file(points, output_file: str = "output.txt") -> None:
    """Prints computed points or 'False' to the specified output file."""
    with open(output_file, "w") as file:
        if points is False:
            file.write("False")
        else:
            for point in points:
                x, y = point
                file.write(f"{x}, {y}\n")

def get_points_in_function():
    """Reads the function from input.txt and processes it."""
    with open("current_char.txt", "r") as char_file:
        char_content = char_file.readline().strip()
        char_content = char_content.split(' ')
        current_char = np.array([
            int(char_content[0]),
            int(char_content[1]),
        ])

    # Read the board size from size.txt
    board_width, board_height = read_board_size("size.txt")
    
    # Read the origin coordinates from O.txt
    origin_coordinates = np.array([0, 0])

    with open("input.txt", "r") as input_file:
        input_content = input_file.readline().strip()
        print('Read content:', input_content)

        can_read, points = get_function_points(input_content, current_char, (board_width, board_height), origin_coordinates)
        if can_read:
            sorted_indices = np.argsort(points[:, 0])
            points = points[sorted_indices]
            print_function_points_to_file(points)

        else:
            print("Unable to compute valid points. Writing 'False' to output.")
            print_function_points_to_file(False)

# Main call
if __name__ == "__main__":
    get_points_in_function()