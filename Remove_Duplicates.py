		--QUESTION 2
def remove_duplicates(input_str):
    res = ""
    for char in input_str:
        if char not in res:
            res += char
    return res


print(remove_duplicates("programming"))  
