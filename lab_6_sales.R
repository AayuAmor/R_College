library(tidyverse)

sales = tibble (
  day =1:5,
  tea_stall = c(800,900,1000,1100,1200),
  resturant = c(8000,8500,9000,9500,10000)
)

sales

sales_long = sales %>%
  #convert to "long" formate (one row per day per business)
  pivot_longer(cols = c(tea_stall,resturant),
               names_to = "business",
               values_to = "amount"
               )

sales_long
summary_table = sales_long %>%
  group_by(business) %>%
  summarise(
    mean_sales = mean(amount),
    var_sales = var(amount),
    sd_sales = sd(amount),
    cv_percent = sd_sales / mean_sales * 100
  )

summary_table

ggplot(sales_long, aes(x = day, y = amount, colour = business))+
  geom_line()

#compare the standard deviations
ggplot(summary_table, aes(x = business, y = sd_sales, fill = business))+
  geom_col()+
  geom_text(aes(label = round(sd_sales, 1 )))

#compare cv
ggplot(summary_table, aes(x = business, y = cv_percent, fill = business))+
  geom_col()+
  geom_text(aes(label = paste0(round(cv_percent, 1), "%")))