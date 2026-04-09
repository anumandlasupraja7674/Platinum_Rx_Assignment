def remove_duplicate_chars(input_string):
    """
    Remove duplicate characters from string while preserving order
    """
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    return result

# Test cases
test_cases = [
    "programming",
    "aabbccdd",
    "abcde",
    "AabbCCdd",
    ""
]

for test in test_cases:
    print(f"'{test}' -> '{remove_duplicate_chars(test)}'")