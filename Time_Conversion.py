
### **Phase 3: Python Solutions**

#### **Python/01_Time_Converter.py**
```python
def minutes_to_hours_minutes(total_minutes):
    """
    Convert total minutes to "X hrs Y minutes" format
    """
    hours = total_minutes // 60
    minutes = total_minutes % 60
    return f"{hours} hrs {minutes} minutes"

# Test cases
test_cases = [30, 60, 90, 130, 145, 0, 360]
for minutes in test_cases:
    print(f"{minutes} minutes = {minutes_to_hours_minutes(minutes)}")