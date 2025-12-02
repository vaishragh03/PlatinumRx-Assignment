
			--QUESTION 1

def minutes_to_human_readable(minutes):
    hours = minutes // 60
    remaining_minutes = minutes % 60
    result = ""
    if hours > 0:
        result += f"{hours} hr" + ("s " if hours > 1 else " ")
    result += f"{remaining_minutes} minute" + ("s" if remaining_minutes != 1 else "")
    return result

print(minutes_to_human_readable(130))  
print(minutes_to_human_readable(110))  


			