# install.packages("tidyverse")
# install.packages("ggplot2")
library(tidyverse)
library(ggplot2)

employees <- data.frame(
    ID = 1:6,
    Name = c("Alice", "Bob", "Charlie", "David", "Eve", "Frank"),
    Age = c(25, 30, 35, 40, 45, 50),
    Department = c("HR", "IT", "Finance", "IT", "HR", "Finance"),
    Salary = c(50000, 60000, 70000, 80000, 55000, 75000)
)

# Explore Data
print('Explore Data')
print('----------')
print('Employees Dataframe')
print(employees)
print('----------')
print('Inspect Structure')
print(str(employees))
print('----------')
print('Summary of the Data')
print(summary(employees))
print('----------')

# Basic Data Manipulation with dplyr
print('Basic Data Manipulation with dplyr')
print('----------')
print('Filter')
it_employees <- employees %>% filter(Department == "IT")
print(it_employees)
print('----------')
print('Select')
new_employees <- employees %>% select(Name, Salary)
print(new_employees)
print('----------')
print('Mutate')
new_employees <- new_employees %>% mutate(Bonus = Salary * 0.10)
print(new_employees)
print('----------')
print('Arrange')
new_employees <- new_employees %>% arrange(desc(Salary))
print(new_employees)
print('----------')
print('Summarize')
average_salary <- employees %>% summarize(Average_Salary = mean(Salary))
print(average_salary)
print('----------')

# Advanced Data Manipulation
print('Advanced Data Manipulation')
print('----------')
print('Groupby and Summarize')
grouped_employees <- employees %>% group_by(Department) %>% summarize(Total_Salary = sum(Salary))
print(grouped_employees)
print('----------')
print('Filter and Mutate')
new_employees <- employees %>% filter(Age > 30) %>% mutate(Experience = Age - 25)
print(new_employees)
print('----------')
print('Combine Operations')
new_employees <- employees %>% filter(Department == "HR") %>% mutate(Bonus = Salary * 0.10) %>% arrange(desc(Bonus))
print(new_employees)
print('----------')
print('Visualize Data')
total_salary_expenditure <- employees %>% group_by(Department) %>% summarize(TotalSalary = sum(Salary))
p <- ggplot(total_salary_expenditure, aes(x = Department, y = TotalSalary)) +
    geom_bar(stat = "identity") +
    labs(title = "Total Salary Expenditure per Department",
        x = "Department",
        y = "Total Salary")
print(p)