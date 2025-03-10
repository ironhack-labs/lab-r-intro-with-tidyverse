install.packages("tidyverse") 
library(tidyverse)
library(dplyr)  


employees <- data.frame(
  ID = 1:6,
  Name = c("Alice", "Bob", "Charlie", "David", "Eve", "Frank"),
  Age = c(25, 30, 35, 40, 45, 50),
  Department = c("HR", "IT", "Finance", "IT", "HR", "Finance"),
  Salary = c(50000, 60000, 70000, 80000, 55000, 75000)
)


str(employees)
summary(employees)


filtered_rows <- employees %>% filter(Department == "IT")
print(filtered_rows)
summary(filtered_rows)

selected_columns <- employees %>% select(Name, Salary)
print(selected_columns)

mutated_df <- employees %>% mutate(Bonus = Salary * 1.1)
print(mutated_df)

sorted_df <- employees %>% arrange(desc(Salary))

summary_df <- employees %>% 
  group_by(Department) %>%
  summarize(Average_Salary = mean(Salary))
print(summary_df)

grouped_dep_data <- employees %>%
  group_by(Department) %>%
  summarize(Total_Salary = sum(Salary))
print(grouped_dep_data)

filtered_mutated_df <- employees %>%
  filter(Age > 30) %>%
  mutate(Experience = Age - 25)
print(filtered_mutated_df)


new_df <- employees %>% 
  filter(Department == "HR") %>%
  mutate(Bonus = Salary * 1.1) %>%
  arrange(desc(Bonus))
print(new_df)

install.packages("ggplot")
library(ggplot2)  

ggplot(grouped_dep_data, aes(x=Department, y=Total_Salary, fill=Department)) +
  geom_bar(stat="identity") +
  labs(title = "Total Salary by department",
       x = "Department",
       y = "Total Salary") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle=45, hjust=1))









