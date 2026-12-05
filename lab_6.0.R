install.packages("nycflights13") # run this only once
library(nycflights13)
data(package ='nycflights13')
View(airlines)
View(airports)
View(planes)
View(weather)
View(flights)

# weather - planes - flights -> Year
#flights - Planes -> tailnum
#flights

delayed_flights = flights %>% # start with the flights
filter(dep_delay>0) %>% # find only the delays
group_by(carrier) %>% # group by airline (carrier)
summarise(num_delay=n()) # count the observations
delayed_flights


flights %>% # start with the flights
filter(dep_delay>0) %>% # find only the delays
group_by(carrier) %>% # group by airline (carrier)
summarise(num_delay=n()) %>% # count the observations
left_join(airlines,by="carrier") %>% # join by common key
filter(num_delay==max(num_delay)) %>% # find most delayed
select(name) # select the airline


flights %>%
group_by(dest) %>%
summarise(mean_delay=mean(arr_delay, na.rm=TRUE)) %>%
filter(mean_delay==min(mean_delay, na.rm=TRUE)) %>%
left_join(airports,by=c("dest"="faa")) %>%
select(name)

#dest, origin, air Time




flights %>%
  filter(origin == "JFK", dest == "SEA") %>%
  summarise(
    min_air_time  = min(air_time, na.rm = TRUE),
    max_air_time  = max(air_time, na.rm = TRUE),
    mean_air_time = mean(air_time, na.rm = TRUE)
  )


flights %>%
  group_by(dest) %>%
  summarise(avg_speed = mean(distance / (air_time / 60), na.rm = TRUE)) %>%
  filter(avg_speed == max(avg_speed, na.rm = TRUE)) %>%
  left_join(airports, by = c("dest" = "faa")) %>%
  select(dest, name, avg_speed)