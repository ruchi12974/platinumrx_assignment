
def time_converter(minutes) :  
    """
    Converts a given number of minutes into a string format of hours and minutes.
    
    Args:
        total_minutes (int): The total minutes to be converted.
        
    Returns:
        str: A formatted string in 'Xhrs Yminutes' format.
    """

    # Using floor division to get total hours
    hours = minutes // 60    

    # Using modulo to get the leftover minutes  
    remaining_minutes = minutes % 60      
    return f"{hours}hrs {remaining_minutes}minutes" 




try:
    # Taking user input and converting to integer
    mins_input = int(input("Enter the number of minutes: "))
        
    # Calling the function and displaying the result
    result = time_converter(mins_input)
    print(result)
        
except ValueError:
    print("Error: Please enter a valid integer for minutes.")