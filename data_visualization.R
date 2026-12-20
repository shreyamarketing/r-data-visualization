# Homework Assignment 8 - Data Visualization

# Load the package (install once with install.packages("openxlsx") if needed)
library(openxlsx)

# Select the Data Visualization Excel file when prompted
file <- file.choose()

# Question 1 - Census: median house values for the 50 states
mydata <- read.xlsx(file, sheet = "Census")
View(mydata)
str(mydata)

# a. Frequency distribution with six intervals of width 100,000
intervals <- seq(0, 600000, 100000)
intervals

# right = TRUE makes each interval open on the left and closed on the right
house_class <- cut(mydata$House_Value, intervals, right = TRUE)
house_frequency <- table(house_class)
house_frequency

house_proportion <- prop.table(house_frequency)
house_proportion

sum(mydata$House_Value <= 300000)

# b. Histogram
hist(mydata$House_Value, breaks = intervals, right = TRUE,
     main = "Histogram of Median House Values", xlab = "Median house value ($)",
     ylab = "Number of states", col = "steelblue")

mean(mydata$House_Value)
median(mydata$House_Value)

# Question 2 - Health: quality of health of 150 patients
mydata <- read.xlsx(file, sheet = "Health")
View(mydata)

# put the ratings in their natural order
mydata$Quality <- factor(mydata$Quality, levels = c("Excellent", "Good", "Fair", "Poor"))

# a. Frequency distribution
quality_frequency <- table(mydata$Quality)
quality_frequency

quality_proportion <- prop.table(quality_frequency)
quality_proportion

# "Good" appeared most often (75 of 150 patients, 50%).

# b. Bar chart
barplot(quality_frequency, main = "Bar Chart of Quality of Health",
        xlab = "Quality of health", ylab = "Number of patients", col = "steelblue")
abline(h = 0)

# Question 3 - Test scores: Final against Midterm (32 students)
mydata <- read.xlsx(file, sheet = "Sheet3")
View(mydata)

plot(Final ~ Midterm, data = mydata,
     main = "Scatterplot of Final against Midterm",
     xlab = "Midterm", ylab = "Final", col = "chocolate", pch = 16)

cor(mydata$Final, mydata$Midterm)

# Question 4 - Bar: Sex and drink choice of 270 customers
mydata <- read.xlsx(file, sheet = "Bar")
View(mydata)

# a. Contingency table (row variable first, column variable second)
mytable <- table(mydata$Sex, mydata$Drink_Choice)
mytable
addmargins(mytable)

sum(mydata$Sex == "male")
sum(mydata$Drink_Choice == "wine")

# b. Probability of beer given the sex (proportions within each row)
prop.table(mytable, 1)

# Male: 142/202 = 0.703. Female: 38/68 = 0.559.

# c. Stacked column chart: the x-axis variable goes in the columns of the table
mynewtable <- table(mydata$Drink_Choice, mydata$Sex)
mynewtable

barplot(mynewtable, legend = rownames(mynewtable),
        main = "Stacked Column Chart of Drink Choice by Sex",
        xlab = "Sex", ylab = "Number of customers",
        col = c("goldenrod", "grey60", "firebrick"), ylim = c(0, 250))
abline(h = 0)

# Question 5 - Highschool SAT: bubble plot (25 high schools)
mydata <- read.xlsx(file, sheet = "Highschool SAT")
View(mydata)

# Step 1: empty plot (type = "n" means no plotting)
plot(Writing ~ Math, data = mydata, type = "n",
     main = "Bubble Plot of SAT Writing against Math Score",
     xlab = "Math score", ylab = "Writing score")

# Step 2: add the bubbles; Test_Takers gives the size of the bubbles
symbols(mydata$Math, mydata$Writing, circles = mydata$Test_Takers,
        inches = 0.25, bg = "blue", add = TRUE)

cor(mydata[, c("Math", "Writing", "Test_Takers")])
