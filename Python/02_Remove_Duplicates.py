def remove_Duplicates(string):
    """
    Removes duplicate characters from a given string while preserving the order of first occurrences.
    
    Parameters:
    string (str): The input string from which duplicates need to be removed.
    
    Returns:
    str: A new string with duplicates removed.
    """
    result = "" 
    for char in string :
        # Check if character is already in our result string
        if char not in result :
            result += char  # Append if it's unique
        
    return result 


input_string = input("Enter a string: ")  # Taking user input
output_string = remove_Duplicates(input_string)  # Calling the function to remove duplicates
print(f"String after removing duplicates: {output_string}")  # Displaying the result