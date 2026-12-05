library(tidyverse)
summary(diamonds)
View(diamonds)

diamonds %>%
  group_by(cut)%>%
  summarise(
    num_diamonds = n()

  )

diamonds %>%
  filter(cut == "Ideal") %>%
  group_by(color) %>%
  summarise(mean_price_per_carat = mean(price / carat)) %>%
  filter(mean_price_per_carat == max(mean_price_per_carat))

print("Aman","Gay")
nchar("Aman")

c("Aman","Gay")
