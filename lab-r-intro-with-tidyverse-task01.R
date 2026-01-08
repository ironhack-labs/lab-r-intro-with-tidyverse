# LAB|Introduction to R and Tidyverse
## Task1: 
```{r}
employees <- data.frame(
  id = 1:6,
  name = c("Alice", "Bob", "Charlie", "David", "Eve", "Frank"),
  age = c(25, 30, 35, 40, 45, 50),
  department = c("HR", "IT", "Finance", "IT", "HR", "Finance"),
  salary = c(50000, 60000, 70000, 80000, 55000, 75000)
)

str(employees)
summary(employees)
```

## Task2:
1. Filter rows: Create a new data frame that includes only employees who work in the "IT" department.
2. Select columns: Create a new data frame that includes only the Name and Salary columns.
3. Add a new column: Add a new column called Bonus that calculates a 10% bonus for each employee based on    their salary.
4. Sort rows: Sort the employees data frame by Salary in descending order.
5. Summarize data: Calculate the average salary for each department.
```{r}
library(dplyr)

# Exercise 1
# filtered_df <- df %>% filter(Age > 30)
filtered_employees <- employees %>% filter(department == "IT")
filtered_employees

# Exercise 2
# selected_df <- df %>% select(Name, Salary)
selected_employees <- employees %>% select(name, salary)
selected_employees

# Exercise 3
# mutated_df <- df %>% mutate(Adjusted_Salary = Salary * 1.1)
employees_mutated <- employees %>% mutate(Salary_with_Bonus = salary * 1.1)
employees_mutated

# Exercise 4
?arrange
employees_sorted <- employees %>% arrange(desc(salary))
employees_sorted
```
