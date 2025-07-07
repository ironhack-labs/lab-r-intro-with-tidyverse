
# Install and load the Tidyverse:

# install.packages("tidyverse")
library(tidyverse)
library(dplyr)
library(ggplot2)

# Create a data frame
employees <- data.frame(
		  ID = 1:6,
		  Name = c("Alice", "Bob", "Charlie", "David", "Eve", "Frank"),
		  Age = c(25, 30, 35, 40, 45, 50),
		  Department = c("HR", "IT", "Finance", "IT", "HR", "Finance"),
		  Salary = c(50000, 60000, 70000, 80000, 55000, 75000)
		)

# Print the employees data frame to the console.
print(employees)

#  the str() function to inspect the structure of the data frame.
print(str(employees))

# Use the summary() function to get a summary of the data.
print(summary(employees))

# Filter rows: Create a new data frame that includes only employees who work in the "IT" department.
it_employees <- employees %>%
    filter(Department == "IT")

print(it_employees)


# Select columns: Create a new data frame that includes only the Name and Salary columns.

name_salary <- employees %>%
    select(Name, Salary)

print(name_salary)

# Add a new column: Add a new column called Bonus that calculates a 10% bonus for each employee based on their salary.

employees <- employees %>%
    mutate(Bonus = Salary * 0.1)

print(employees)

# Sort rows: Sort the employees data frame by Salary in descending order.
employees <- employees %>%
    arrange(desc(Salary))

print(employees)

# Summarize data: Calculate the average salary for each department.

avg_of_departments <- employees %>% 
    group_by(Department) %>%
    reframe(Department, avg_salary = mean(Salary))

print(avg_of_departments)

# Group and summarize: Group the data by Department and calculate the total salary expenditure for each department.
total_salaries <- employees %>% 
    group_by(Department) %>%
    reframe(Department, total_salary = sum(Salary))

print(total_salaries)

# Filter and mutate:
# Create a new data frame that includes only employees older than 30 and 
# adds a column called Experience that assumes each employee has Age - 25 years of experience.
exp_df <- employees %>%
    filter(Age > 30) %>%
    mutate(Experience = Age - 25)

print(exp_df)

# Combine operations: 
# Create a new data frame that includes employees from the "HR" department, 
# adds a Bonus column (10% of salary), and sorts the data by Bonus in descending order.
combined_df <- employees %>%
    filter(Department == "HR") %>%
    mutate(Bonus = Salary * 0.1) %>%
    arrange(desc(Salary))

print(combined_df)

# Visualize data:
# Use ggplot2 to create a bar plot showing the total salary expenditure by department.

print(
    ggplot(total_salaries, aes(x = Department, y = total_salary)) +
        geom_bar(stat = "identity", fill = "steelblue") +
        labs(
            title = "Total Salary Expenditure by Department",
            x = "Department",
            y = "Total Salary"
        ) +
        theme_minimal()
        )